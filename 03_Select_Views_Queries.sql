USE UniversityLibraryDB;
GO

-- VIEW 1: Student Portal — Available Copies + Exact Physical Location
CREATE OR ALTER VIEW vw_AvailableCopies AS
SELECT
    bc.Accession_No,
    b.Call_No,
    b.Title,
    b.Edition,
    a.Author_Name,
    c.Category_Name,
    p.Publisher_Name,
    r.Rack_Code,
    r.Floor_No,
    r.Side AS Rack_Side,
    b.Shelf_No
FROM BOOK_COPY bc
JOIN BOOK b ON bc.Book_ID = b.Book_ID
JOIN AUTHOR a ON b.Author_ID = a.Author_ID
JOIN CATEGORY c ON b.Category_ID = c.Category_ID
JOIN PUBLISHER p ON b.Publisher_ID = p.Publisher_ID
JOIN RACK r ON b.Rack_ID = r.Rack_ID
WHERE bc.Status = 'Available';
GO

-- VIEW 2: Librarian Desk — Currently Active & Overdue Loans
CREATE OR ALTER VIEW vw_ActiveLoans AS
SELECT
    ir.Issue_ID,
    m.Member_Code,
    m.Full_Name AS Member_Name,
    m.Member_Type,
    bc.Accession_No,
    b.Call_No,
    b.Title,
    s.Full_Name AS Issued_By,
    ir.Issue_Date,
    ir.Due_Date,
    CASE
        WHEN CAST(GETDATE() AS DATE) > ir.Due_Date
        THEN DATEDIFF(DAY, ir.Due_Date, CAST(GETDATE() AS DATE))
        ELSE 0
    END AS Days_Overdue
FROM ISSUE_RECORD ir
JOIN MEMBER m ON ir.Member_ID = m.Member_ID
JOIN BOOK_COPY bc ON ir.Copy_ID = bc.Copy_ID
JOIN BOOK b ON bc.Book_ID = b.Book_ID
JOIN STAFF s ON ir.Issued_By_Staff_ID = s.Staff_ID
WHERE ir.Return_Date IS NULL;
GO

-- VIEW 3: Admin Reports — Unpaid Fines Summary
CREATE OR ALTER VIEW vw_UnpaidFines AS
SELECT
    f.Fine_ID,
    f.Issue_ID,
    m.Member_Code,
    m.Full_Name AS Member_Name,
    bc.Accession_No,
    b.Title,
    ir.Due_Date,
    ir.Return_Date,
    f.Fine_Amount
FROM FINE f
JOIN ISSUE_RECORD ir ON f.Issue_ID = ir.Issue_ID
JOIN MEMBER m ON ir.Member_ID = m.Member_ID
JOIN BOOK_COPY bc ON ir.Copy_ID = bc.Copy_ID
JOIN BOOK b ON bc.Book_ID = b.Book_ID
WHERE f.Paid_Status = 'Unpaid';
GO

-- ===== DEMO & EXAM QUERIES =====
-- 1. Quick health check counts (expect: 50 | 65 | 8 | 10 | 3)
SELECT
    (SELECT COUNT(*) FROM BOOK) AS Total_Titles,
    (SELECT COUNT(*) FROM BOOK_COPY) AS Total_Copies,
    (SELECT COUNT(*) FROM MEMBER) AS Total_Members,
    (SELECT COUNT(*) FROM ISSUE_RECORD) AS Total_Loans,
    (SELECT COUNT(*) FROM FINE) AS Total_Fines;

-- 2. Catalog lookup (try changing 'Database')
SELECT * FROM vw_AvailableCopies
WHERE Title LIKE '%Database%' OR Category_Name LIKE '%Database%'
ORDER BY Rack_Code, Shelf_No, Title;

-- 3. Overdue books right now
SELECT * FROM vw_ActiveLoans
WHERE Days_Overdue > 0
ORDER BY Days_Overdue DESC;

-- 4. Total unpaid fines per member
SELECT
    m.Member_Code,
    m.Full_Name,
    COUNT(f.Fine_ID) AS Unpaid_Count,
    SUM(f.Fine_Amount) AS Total_Unpaid_Rs
FROM MEMBER m
JOIN ISSUE_RECORD ir ON m.Member_ID = ir.Member_ID
JOIN FINE f ON ir.Issue_ID = f.Issue_ID
WHERE f.Paid_Status = 'Unpaid'
GROUP BY m.Member_Code, m.Full_Name;

-- 5. Inventory summary per category & rack
SELECT
    c.Category_Name,
    r.Rack_Code,
    r.Side,
    COUNT(bc.Copy_ID) AS Total_Copies,
    SUM(CASE WHEN bc.Status = 'Available' THEN 1 ELSE 0 END) AS Available_Copies,
    SUM(CASE WHEN bc.Status = 'Issued' THEN 1 ELSE 0 END) AS Issued_Copies,
    SUM(CASE WHEN bc.Status = 'Reference' THEN 1 ELSE 0 END) AS Reference_Copies
FROM BOOK_COPY bc
JOIN BOOK b ON bc.Book_ID = b.Book_ID
JOIN CATEGORY c ON b.Category_ID = c.Category_ID
JOIN RACK r ON b.Rack_ID = r.Rack_ID
GROUP BY c.Category_Name, r.Rack_Code, r.Side
ORDER BY r.Rack_Code, r.Side, c.Category_Name;

-- 6. Members who have NEVER borrowed a book (anti-join)
SELECT m.Member_Code, m.Full_Name, m.Member_Type
FROM MEMBER m
LEFT JOIN ISSUE_RECORD ir ON m.Member_ID = ir.Member_ID
WHERE ir.Issue_ID IS NULL;