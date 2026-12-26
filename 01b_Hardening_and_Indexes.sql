USE UniversityLibraryDB;
GO

-- Extra business-rule CHECK constraints
ALTER TABLE BOOK_COPY
ADD CONSTRAINT chk_Copy_Price_NonNeg CHECK (Purchase_Price >= 0);

ALTER TABLE ISSUE_RECORD
ADD CONSTRAINT chk_Issue_Due_After_Issue CHECK (Due_Date >= Issue_Date),
    CONSTRAINT chk_Issue_Return_After_Issue CHECK (Return_Date IS NULL OR Return_Date >= Issue_Date);

ALTER TABLE FINE
ADD CONSTRAINT chk_Fine_Amount_Pos CHECK (Fine_Amount > 0);
GO

-- Performance indexes for fast catalog searches & status filters
CREATE NONCLUSTERED INDEX IX_BOOK_Title ON BOOK (Title);
CREATE NONCLUSTERED INDEX IX_BOOK_CallNo ON BOOK (Call_No);
CREATE NONCLUSTERED INDEX IX_BOOK_COPY_Status ON BOOK_COPY (Status) INCLUDE (Book_ID, Accession_No);
CREATE NONCLUSTERED INDEX IX_ISSUE_OpenLoans ON ISSUE_RECORD (Member_ID, Copy_ID) WHERE Return_Date IS NULL;
GO