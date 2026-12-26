CREATE DATABASE UniversityLibraryDB;
GO
USE UniversityLibraryDB;
GO

-- =============================================
-- MODULE 1: PEOPLE (STAFF & MEMBERS)
-- =============================================
CREATE TABLE DESIGNATION (
    Designation_ID INT IDENTITY(1,1) PRIMARY KEY,
    Designation_Title VARCHAR(50) NOT NULL UNIQUE,
    Can_Issue_Books BIT NOT NULL DEFAULT 0
);

CREATE TABLE STAFF (
    Staff_ID INT IDENTITY(1,1) PRIMARY KEY,
    Staff_Code VARCHAR(20) NOT NULL UNIQUE,
    Full_Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(20),
    Designation_ID INT NOT NULL,
    FOREIGN KEY (Designation_ID) REFERENCES DESIGNATION(Designation_ID)
);

CREATE TABLE MEMBER (
    Member_ID INT IDENTITY(1,1) PRIMARY KEY,
    Member_Code VARCHAR(20) NOT NULL UNIQUE,
    Member_Type VARCHAR(10) NOT NULL CHECK (Member_Type IN ('Student', 'Faculty')),
    Full_Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(20),
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE STUDENT (
    Member_ID INT PRIMARY KEY,
    Roll_No VARCHAR(20) NOT NULL,
    Reg_No VARCHAR(30) NOT NULL UNIQUE,
    Program VARCHAR(50) NOT NULL,
    Semester INT NOT NULL,
    FOREIGN KEY (Member_ID) REFERENCES MEMBER(Member_ID)
);

CREATE TABLE FACULTY (
    Member_ID INT PRIMARY KEY,
    Faculty_Code VARCHAR(30) NOT NULL UNIQUE,
    Designation VARCHAR(50) NOT NULL,
    Qualification VARCHAR(50),
    Department VARCHAR(50),
    Contract_Type VARCHAR(20) CHECK (Contract_Type IN ('Permanent', 'Visiting')),
    FOREIGN KEY (Member_ID) REFERENCES MEMBER(Member_ID)
);

-- =============================================
-- MODULE 2: CATALOG, SUPPLIERS & RACKS
-- =============================================
CREATE TABLE PUBLISHER (
    Publisher_ID INT IDENTITY(1,1) PRIMARY KEY,
    Publisher_Name VARCHAR(100) NOT NULL UNIQUE,
    Contact VARCHAR(20),
    Email VARCHAR(100)
);

CREATE TABLE AUTHOR (
    Author_ID INT IDENTITY(1,1) PRIMARY KEY,
    Author_Name VARCHAR(100) NOT NULL
);

CREATE TABLE CATEGORY (
    Category_ID INT IDENTITY(1,1) PRIMARY KEY,
    Category_Name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE RACK (
    Rack_ID INT IDENTITY(1,1) PRIMARY KEY,
    Rack_Code VARCHAR(15) NOT NULL,
    Floor_No INT NOT NULL,
    Side VARCHAR(10) NOT NULL CHECK (Side IN ('Left', 'Right')),
    Dewey_Range VARCHAR(30),
    UNIQUE (Rack_Code, Side)
);

CREATE TABLE BOOK (
    Book_ID INT IDENTITY(1,1) PRIMARY KEY,
    ISBN VARCHAR(25) UNIQUE,
    Call_No VARCHAR(25) NOT NULL,
    Title VARCHAR(150) NOT NULL,
    Edition INT NOT NULL DEFAULT 1,
    Author_ID INT NOT NULL,
    Category_ID INT NOT NULL,
    Publisher_ID INT NOT NULL,
    Rack_ID INT NOT NULL,
    Shelf_No INT NOT NULL,
    FOREIGN KEY (Author_ID) REFERENCES AUTHOR(Author_ID),
    FOREIGN KEY (Category_ID) REFERENCES CATEGORY(Category_ID),
    FOREIGN KEY (Publisher_ID) REFERENCES PUBLISHER(Publisher_ID),
    FOREIGN KEY (Rack_ID) REFERENCES RACK(Rack_ID)
);

CREATE TABLE BOOK_BATCH (
    Batch_ID INT IDENTITY(1,1) PRIMARY KEY,
    Supplier_Name VARCHAR(100) NOT NULL,
    Arrival_Date DATE NOT NULL
);

CREATE TABLE BOOK_COPY (
    Copy_ID INT IDENTITY(1,1) PRIMARY KEY,
    Accession_No VARCHAR(20) NOT NULL UNIQUE,
    Book_ID INT NOT NULL,
    Batch_ID INT NOT NULL,
    Purchase_Price DECIMAL(10, 2) NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Available' CHECK (Status IN ('Available', 'Issued', 'Reference')),
    FOREIGN KEY (Book_ID) REFERENCES BOOK(Book_ID),
    FOREIGN KEY (Batch_ID) REFERENCES BOOK_BATCH(Batch_ID)
);

-- =============================================
-- MODULE 3: CIRCULATION (ISSUE & FINE)
-- =============================================
CREATE TABLE ISSUE_RECORD (
    Issue_ID INT IDENTITY(1,1) PRIMARY KEY,
    Member_ID INT NOT NULL,
    Copy_ID INT NOT NULL,
    Issued_By_Staff_ID INT NOT NULL,
    Issue_Date DATE NOT NULL,
    Due_Date DATE NOT NULL,
    Return_Date DATE NULL,
    FOREIGN KEY (Member_ID) REFERENCES MEMBER(Member_ID),
    FOREIGN KEY (Copy_ID) REFERENCES BOOK_COPY(Copy_ID),
    FOREIGN KEY (Issued_By_Staff_ID) REFERENCES STAFF(Staff_ID)
);

CREATE TABLE FINE (
    Fine_ID INT IDENTITY(1,1) PRIMARY KEY,
    Issue_ID INT NOT NULL UNIQUE,
    Fine_Amount DECIMAL(10, 2) NOT NULL,
    Paid_Status VARCHAR(10) NOT NULL DEFAULT 'Unpaid' CHECK (Paid_Status IN ('Paid', 'Unpaid')),
    FOREIGN KEY (Issue_ID) REFERENCES ISSUE_RECORD(Issue_ID)
);

