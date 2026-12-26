USE UniversityLibraryDB;
GO

-- =============================================
-- 1. ISSUE A BOOK (Process 3.0)
-- Policy: Students 14 days (max 3 books),
--         Faculty  30 days (max 5 books),
--         Blocked if member has unpaid fines.
-- =============================================
CREATE OR ALTER PROCEDURE sp_IssueBook
    @Member_Code  VARCHAR(20),
    @Accession_No VARCHAR(20),
    @Staff_Code   VARCHAR(20),
    @Issue_Date   DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    SET @Issue_Date = ISNULL(@Issue_Date, CAST(GETDATE() AS DATE));

    DECLARE @Staff_ID INT, @Can_Issue BIT, @Staff_Name VARCHAR(100);
    DECLARE @Member_ID INT, @Member_Type VARCHAR(10), @Member_Name VARCHAR(100);
    DECLARE @Copy_ID INT, @Copy_Status VARCHAR(20), @Active_Loans INT, @Max_Loans INT;
    DECLARE @Due_Date DATE, @New_Issue_ID INT;

    BEGIN TRY
        -- Validate staff & issuing permission
        SELECT @Staff_ID = s.Staff_ID, @Can_Issue = d.Can_Issue_Books, @Staff_Name = s.Full_Name
        FROM STAFF s
        JOIN DESIGNATION d ON s.Designation_ID = d.Designation_ID
        WHERE s.Staff_Code = @Staff_Code;

        IF @Staff_ID IS NULL
            THROW 50001, 'Staff code not found.', 1;
        IF @Can_Issue = 0
            THROW 50002, 'This staff designation is not authorized to issue books.', 1;

        -- Validate member
        SELECT @Member_ID = Member_ID, @Member_Type = Member_Type, @Member_Name = Full_Name
        FROM MEMBER
        WHERE Member_Code = @Member_Code;

        IF @Member_ID IS NULL
            THROW 50003, 'Member code not found.', 1;

        -- Block issue if member has unpaid fines
        IF EXISTS (
            SELECT 1
            FROM FINE f
            JOIN ISSUE_RECORD ir ON f.Issue_ID = ir.Issue_ID
            WHERE ir.Member_ID = @Member_ID AND f.Paid_Status = 'Unpaid'
        )
            THROW 50004, 'Member has unpaid fines. Clear fines before issuing a new book.', 1;

        -- Check active loan limit
        SET @Max_Loans = CASE WHEN @Member_Type = 'Faculty' THEN 5 ELSE 3 END;
        SELECT @Active_Loans = COUNT(*)
        FROM ISSUE_RECORD
        WHERE Member_ID = @Member_ID AND Return_Date IS NULL;

        IF @Active_Loans >= @Max_Loans
            THROW 50005, 'Member has reached the maximum active book limit.', 1;

        SET @Due_Date = DATEADD(DAY, CASE WHEN @Member_Type = 'Faculty' THEN 30 ELSE 14 END, @Issue_Date);

        BEGIN TRANSACTION;

        -- Lock and validate physical copy (prevents double-issuing)
        SELECT @Copy_ID = Copy_ID, @Copy_Status = Status
        FROM BOOK_COPY WITH (UPDLOCK, ROWLOCK)
        WHERE Accession_No = @Accession_No;

        IF @Copy_ID IS NULL
            THROW 50006, 'Accession number not found.', 1;
        IF @Copy_Status <> 'Available'
            THROW 50007, 'Book copy is not available (already Issued or Reference only).', 1;

        -- Insert loan BEFORE flipping copy status so the trigger sees 'Available'
        INSERT INTO ISSUE_RECORD (Member_ID, Copy_ID, Issued_By_Staff_ID, Issue_Date, Due_Date, Return_Date)
        VALUES (@Member_ID, @Copy_ID, @Staff_ID, @Issue_Date, @Due_Date, NULL);

        SET @New_Issue_ID = SCOPE_IDENTITY();

        UPDATE BOOK_COPY
        SET Status = 'Issued'
        WHERE Copy_ID = @Copy_ID;

        COMMIT TRANSACTION;

        -- Output: Issue Slip
        SELECT
            @New_Issue_ID AS Issue_ID,
            @Member_Code  AS Member_Code,
            @Member_Name  AS Member_Name,
            bc.Accession_No,
            b.Call_No,
            b.Title,
            @Staff_Name   AS Issued_By,
            @Issue_Date   AS Issue_Date,
            @Due_Date     AS Due_Date
        FROM BOOK_COPY bc
        JOIN BOOK b ON bc.Book_ID = b.Book_ID
        WHERE bc.Copy_ID = @Copy_ID;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

-- =============================================
-- 2. RETURN A BOOK & AUTO-CALCULATE FINE (Process 4.0)
-- Default fine rate: Rs. 50.00 per overdue day
-- =============================================
CREATE OR ALTER PROCEDURE sp_ReturnBook
    @Accession_No VARCHAR(20),
    @Return_Date  DATE = NULL,
    @Fine_Per_Day DECIMAL(10, 2) = 50.00
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    SET @Return_Date = ISNULL(@Return_Date, CAST(GETDATE() AS DATE));

    DECLARE @Copy_ID INT, @Issue_ID INT, @Member_ID INT;
    DECLARE @Issue_Date DATE, @Due_Date DATE;
    DECLARE @Days_Late INT, @Fine_Amount DECIMAL(10, 2), @Fine_ID INT = NULL;

    BEGIN TRY
        IF @Fine_Per_Day < 0
            THROW 50013, 'Fine per day cannot be negative.', 1;

        BEGIN TRANSACTION;

        SELECT @Copy_ID = Copy_ID
        FROM BOOK_COPY WITH (UPDLOCK, ROWLOCK)
        WHERE Accession_No = @Accession_No;

        IF @Copy_ID IS NULL
            THROW 50010, 'Accession number not found.', 1;

        SELECT @Issue_ID = Issue_ID, @Member_ID = Member_ID, @Issue_Date = Issue_Date, @Due_Date = Due_Date
        FROM ISSUE_RECORD WITH (UPDLOCK, ROWLOCK)
        WHERE Copy_ID = @Copy_ID AND Return_Date IS NULL;

        IF @Issue_ID IS NULL
            THROW 50011, 'No active loan found for this book copy.', 1;

        IF @Return_Date < @Issue_Date
            THROW 50012, 'Return date cannot be earlier than the issue date.', 1;

        -- Close loan & free copy
        UPDATE ISSUE_RECORD
        SET Return_Date = @Return_Date
        WHERE Issue_ID = @Issue_ID;

        UPDATE BOOK_COPY
        SET Status = 'Available'
        WHERE Copy_ID = @Copy_ID;

        -- Calculate overdue fine (only inserts if > 0, matching CHECK constraint)
        SET @Days_Late = CASE WHEN @Return_Date > @Due_Date
                              THEN DATEDIFF(DAY, @Due_Date, @Return_Date)
                              ELSE 0 END;
        SET @Fine_Amount = @Days_Late * @Fine_Per_Day;

        IF @Fine_Amount > 0
        BEGIN
            INSERT INTO FINE (Issue_ID, Fine_Amount, Paid_Status)
            VALUES (@Issue_ID, @Fine_Amount, 'Unpaid');

            SET @Fine_ID = SCOPE_IDENTITY();
        END

        COMMIT TRANSACTION;

        -- Output: Return & Fine Receipt
        SELECT
            @Issue_ID    AS Issue_ID,
            m.Member_Code,
            m.Full_Name  AS Member_Name,
            bc.Accession_No,
            b.Title,
            @Due_Date    AS Due_Date,
            @Return_Date AS Return_Date,
            @Days_Late   AS Days_Late,
            @Fine_ID     AS Fine_ID,
            @Fine_Amount AS Fine_Amount,
            CASE WHEN @Fine_Amount > 0 THEN 'Unpaid' ELSE 'No Fine' END AS Fine_Status
        FROM MEMBER m
        JOIN BOOK_COPY bc ON bc.Copy_ID = @Copy_ID
        JOIN BOOK b ON bc.Book_ID = b.Book_ID
        WHERE m.Member_ID = @Member_ID;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

-- =============================================
-- 3. SETTLE AN UNPAID FINE
-- =============================================
CREATE OR ALTER PROCEDURE sp_PayFine
    @Fine_ID INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @Current_Status VARCHAR(10);

    BEGIN TRY
        BEGIN TRANSACTION;

        SELECT @Current_Status = Paid_Status
        FROM FINE WITH (UPDLOCK, ROWLOCK)
        WHERE Fine_ID = @Fine_ID;

        IF @Current_Status IS NULL
            THROW 50020, 'Fine record not found.', 1;
        IF @Current_Status = 'Paid'
            THROW 50021, 'This fine is already marked as Paid.', 1;

        UPDATE FINE
        SET Paid_Status = 'Paid'
        WHERE Fine_ID = @Fine_ID;

        COMMIT TRANSACTION;

        -- Output: Fine Payment Receipt
        SELECT
            f.Fine_ID,
            f.Issue_ID,
            m.Member_Code,
            m.Full_Name AS Member_Name,
            f.Fine_Amount,
            f.Paid_Status
        FROM FINE f
        JOIN ISSUE_RECORD ir ON f.Issue_ID = ir.Issue_ID
        JOIN MEMBER m ON ir.Member_ID = m.Member_ID
        WHERE f.Fine_ID = @Fine_ID;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

-- =============================================
-- 4. SAFETY TRIGGER: Block raw INSERTs on Reference or Issued copies
-- =============================================
CREATE OR ALTER TRIGGER trg_BlockReferenceOrIssuedCopy
ON ISSUE_RECORD
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN BOOK_COPY bc ON i.Copy_ID = bc.Copy_ID
        WHERE bc.Status IN ('Reference', 'Issued')
    )
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50030, 'Blocked: Cannot issue a copy marked Reference or already Issued.', 1;
    END
END;
GO