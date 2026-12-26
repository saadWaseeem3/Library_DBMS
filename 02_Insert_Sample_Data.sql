USE UniversityLibraryDB;
GO

-- 1. DESIGNATION (IDs 1-3)
INSERT INTO DESIGNATION (Designation_Title, Can_Issue_Books) VALUES
('Librarian', 1),
('Assistant Librarian', 1),
('Maintenance', 0);

-- 2. STAFF (IDs 1-4)
INSERT INTO STAFF (Staff_Code, Full_Name, Phone, Designation_ID) VALUES
('LIB-001', 'Tariq Mahmood',  '0300-1234567', 1),
('LIB-002', 'Sanaullah Khan', '0301-2345678', 2),
('LIB-003', 'Nadia Parveen',  '0302-3456789', 2),
('MNT-001', 'Kamran Ali',     '0321-7654321', 3);

-- 3. MEMBER (IDs 1-8: 5 Students, 3 Faculty)
INSERT INTO MEMBER (Member_Code, Member_Type, Full_Name, Phone, Email) VALUES
('MEM-001', 'Student', 'Ali Raza',           '0301-1112233', 'ali.raza@uni.edu.pk'),
('MEM-002', 'Faculty', 'Dr. Usman Tariq',    '0333-4445566', 'usman.tariq@uni.edu.pk'),
('MEM-003', 'Student', 'Ayesha Siddiqui',    '0302-2223344', 'ayesha.s@uni.edu.pk'),
('MEM-004', 'Student', 'Bilal Ahmed',        '0303-3334455', 'bilal.a@uni.edu.pk'),
('MEM-005', 'Student', 'Hira Fatima',        '0304-4445566', 'hira.f@uni.edu.pk'),
('MEM-006', 'Student', 'Hamza Qureshi',      '0305-5556677', 'hamza.q@uni.edu.pk'),
('MEM-007', 'Faculty', 'Prof. Sadia Nawaz',  '0334-5556677', 'sadia.nawaz@uni.edu.pk'),
('MEM-008', 'Faculty', 'Dr. Kashif Mehmood', '0335-6667788', 'kashif.m@uni.edu.pk');

-- 4. STUDENT SUBTYPES
INSERT INTO STUDENT (Member_ID, Roll_No, Reg_No, Program, Semester) VALUES
(1, '011', 'BSCS-F23-011', 'BS Computer Science', 5),
(3, '018', 'BSSE-F24-018', 'BS Software Engineering', 3),
(4, '024', 'BSSE-F24-024', 'BS Software Engineering', 3),
(5, '009', 'BSIT-F23-009', 'BS Information Technology', 5),
(6, '032', 'BSCS-F25-032', 'BS Computer Science', 1);

-- 5. FACULTY SUBTYPES
INSERT INTO FACULTY (Member_ID, Faculty_Code, Designation, Qualification, Department, Contract_Type) VALUES
(2, 'FAC-CS-04', 'Assistant Professor', 'PhD', 'Computer Science', 'Permanent'),
(7, 'FAC-SE-02', 'Lecturer',            'MS',  'Software Engineering', 'Permanent'),
(8, 'FAC-IT-07', 'Visiting Faculty',    'PhD', 'Information Technology', 'Visiting');

-- 6. PUBLISHER (IDs 1-15)
INSERT INTO PUBLISHER (Publisher_Name, Contact, Email) VALUES
('Pearson Education',         '042-35761234', 'orders@pearson.example'),
('Addison Wesley',            '042-35769999', 'sales@aw.example'),
('McGraw-Hill Education',     '042-35761111', 'sales@mgh.example'),
('MIT Press',                 NULL,           'orders@mitpress.example'),
('O''Reilly Media',           NULL,           'orders@oreilly.example'),
('Prentice Hall',             NULL,           'orders@ph.example'),
('Wiley',                     NULL,           'sales@wiley.example'),
('Oxford University Press',   '042-35771234', 'orders@oup.example'),
('Cambridge University Press',NULL,           'sales@cup.example'),
('Cengage Learning',          NULL,           'sales@cengage.example'),
('Manning Publications',      NULL,           'sales@manning.example'),
('No Starch Press',           NULL,           'sales@nostarch.example'),
('Caravan Book House',        '042-37241234', 'orders@caravan.example'),
('Morgan Kaufmann',           NULL,           'sales@mk.example'),
('Wellesley-Cambridge Press', NULL,           'sales@wcp.example');

-- 7. AUTHOR (IDs 1-45)
INSERT INTO AUTHOR (Author_Name) VALUES
('Jeffrey D. Ullman'),     -- 1
('Ramez Elmasri'),         -- 2
('Abraham Silberschatz'),  -- 3
('C. J. Date'),            -- 4
('Raghu Ramakrishnan'),    -- 5
('Jeffrey A. Hoffer'),     -- 6
('Thomas Connolly'),       -- 7
('Robert Lafore'),         -- 8
('Bjarne Stroustrup'),     -- 9
('Paul Deitel'),           -- 10
('Herbert Schildt'),       -- 11
('Brian W. Kernighan'),    -- 12
('Robert C. Martin'),      -- 13
('Erich Gamma'),           -- 14
('Andrew Hunt'),           -- 15
('Eric Matthes'),          -- 16
('Jon Skeet'),             -- 17
('Thomas H. Cormen'),      -- 18
('Robert Sedgewick'),      -- 19
('Sanjoy Dasgupta'),       -- 20
('Mark Allen Weiss'),      -- 21
('Jon Kleinberg'),         -- 22
('Andrew S. Tanenbaum'),   -- 23
('William Stallings'),     -- 24
('James F. Kurose'),       -- 25
('Behrouz A. Forouzan'),   -- 26
('Ian Sommerville'),       -- 27
('Roger S. Pressman'),     -- 28
('Martin Fowler'),         -- 29
('Grady Booch'),           -- 30
('George B. Thomas'),      -- 31
('James Stewart'),         -- 32
('Howard Anton'),          -- 33
('Gilbert Strang'),        -- 34
('Kenneth H. Rosen'),      -- 35
('Susanna S. Epp'),        -- 36
('Sheldon Ross'),          -- 37
('Ronald E. Walpole'),     -- 38
('M. Morris Mano'),        -- 39
('Thomas L. Floyd'),       -- 40
('David A. Patterson'),    -- 41
('Randal E. Bryant'),      -- 42
('Raymond Murphy'),        -- 43
('Herta A. Murphy'),       -- 44
('Ikram Rabbani');         -- 45

-- 8. CATEGORY (IDs 1-8)
INSERT INTO CATEGORY (Category_Name) VALUES
('Database Systems'),              -- 1
('Programming & OOP'),             -- 2
('Data Structures & Algorithms'),  -- 3
('Operating Systems & Networks'),  -- 4
('Software Engineering'),          -- 5
('Mathematics & Statistics'),      -- 6
('Digital Logic & Architecture'),  -- 7
('English & Humanities');          -- 8

-- 9. RACK (IDs 1-8)
INSERT INTO RACK (Rack_Code, Floor_No, Side, Dewey_Range) VALUES
('R-01', 1, 'Left',  '005.44-005.74'),  -- 1
('R-01', 1, 'Right', '005.13-005.43'),  -- 2
('R-02', 1, 'Left',  '005.10-005.12'),  -- 3
('R-02', 1, 'Right', '004.22-004.65'),  -- 4
('R-03', 2, 'Left',  '510.00-515.99'),  -- 5
('R-03', 2, 'Right', '519.00-519.99'),  -- 6
('R-04', 2, 'Left',  '621.38-621.39'),  -- 7
('R-04', 2, 'Right', '428.00-954.91');  -- 8

-- 10. BOOK (50 Real Textbooks, IDs 1-50)
INSERT INTO BOOK (ISBN, Call_No, Title, Edition, Author_ID, Category_ID, Publisher_ID, Rack_ID, Shelf_No) VALUES
-- Database Systems (1-7)
('978-81-317-1535-2', '005.74 ULL', 'A First Course in Database Systems',                          2,  1, 1,  1, 1, 2),
('978-0201542639',    '005.74 ELF', 'Fundamentals of Database Systems',                            3,  2, 1,  2, 1, 2),
('PENDING-003',       '005.74 SIL', 'Database System Concepts',                                    7,  3, 1,  3, 1, 2),
('PENDING-004',       '005.74 DAT', 'An Introduction to Database Systems',                         8,  4, 1,  2, 1, 2),
('PENDING-005',       '005.74 RAM', 'Database Management Systems',                                 3,  5, 1,  3, 1, 3),
('PENDING-006',       '005.74 HOF', 'Modern Database Management',                                 12,  6, 1,  1, 1, 3),
('PENDING-007',       '005.74 CON', 'Database Systems: A Practical Approach',                      6,  7, 1,  1, 1, 3),
-- Programming & OOP (8-18)
('PENDING-008',       '005.133 LAF', 'Object-Oriented Programming in C++',                         4,  8, 2,  1, 2, 1),
('PENDING-009',       '005.133 STR', 'The C++ Programming Language',                               4,  9, 2,  2, 2, 1),
('PENDING-010',       '005.133 DEI', 'C++ How to Program',                                        10, 10, 2,  1, 2, 1),
('PENDING-011',       '005.133 DEJ', 'Java How to Program',                                       11, 10, 2,  1, 2, 2),
('PENDING-012',       '005.133 SCH', 'Java: The Complete Reference',                              12, 11, 2,  3, 2, 2),
('PENDING-013',       '005.133 KER', 'The C Programming Language',                                 2, 12, 2,  6, 2, 1),
('PENDING-014',       '005.1 MAR',   'Clean Code',                                                 1, 13, 2,  6, 2, 3),
('PENDING-015',       '005.12 GAM',  'Design Patterns',                                            1, 14, 2,  2, 2, 3),
('PENDING-016',       '005.1 HUN',   'The Pragmatic Programmer',                                   2, 15, 2,  2, 2, 3),
('PENDING-017',       '005.133 MAT', 'Python Crash Course',                                        3, 16, 2, 12, 2, 4),
('PENDING-018',       '005.133 SKE', 'C# in Depth',                                                4, 17, 2, 11, 2, 4),
-- Data Structures & Algorithms (19-23)
('PENDING-019',       '005.1 COR',   'Introduction to Algorithms',                                 4, 18, 3,  4, 3, 1),
('PENDING-020',       '005.1 SED',   'Algorithms',                                                 4, 19, 3,  2, 3, 1),
('PENDING-021',       '005.1 DAS',   'Algorithms',                                                 1, 20, 3,  3, 3, 1),
('PENDING-022',       '005.73 WEI',  'Data Structures and Algorithm Analysis in C++',              4, 21, 3,  1, 3, 2),
('PENDING-023',       '005.1 KLE',   'Algorithm Design',                                           1, 22, 3,  1, 3, 2),
-- Operating Systems & Networks (24-30)
('PENDING-024',       '005.43 SIL',  'Operating System Concepts',                                 10,  3, 4,  7, 2, 5),
('PENDING-025',       '005.43 TAN',  'Modern Operating Systems',                                   5, 23, 4,  1, 2, 5),
('PENDING-026',       '005.43 STA',  'Operating Systems: Internals and Design Principles',         9, 24, 4,  1, 2, 5),
('PENDING-027',       '004.65 KUR',  'Computer Networking: A Top-Down Approach',                   8, 25, 4,  1, 4, 2),
('PENDING-028',       '004.65 TAN',  'Computer Networks',                                          6, 23, 4,  1, 4, 2),
('PENDING-029',       '004.65 FOR',  'Data Communications and Networking',                         5, 26, 4,  3, 4, 2),
('PENDING-030',       '004.65 STA',  'Data and Computer Communications',                          10, 24, 4,  1, 4, 3),
-- Software Engineering (31-35)
('PENDING-031',       '005.1 SOM',   'Software Engineering',                                      10, 27, 5,  1, 3, 3),
('PENDING-032',       '005.1 PRE',   'Software Engineering: A Practitioner''s Approach',           9, 28, 5,  3, 3, 3),
('PENDING-033',       '005.1 FOW',   'Refactoring',                                                2, 29, 5,  2, 3, 4),
('PENDING-034',       '005.12 BOO',  'Object-Oriented Analysis and Design',                        3, 30, 5,  2, 3, 4),
('PENDING-035',       '005.12 MAR',  'Clean Architecture',                                         1, 13, 5,  6, 3, 4),
-- Mathematics & Statistics (36-43)
('PENDING-036',       '515.15 THO',  'Thomas'' Calculus',                                         14, 31, 6,  1, 5, 1),
('PENDING-037',       '515.15 STE',  'Calculus: Early Transcendentals',                            9, 32, 6, 10, 5, 1),
('PENDING-038',       '512.5 ANT',   'Elementary Linear Algebra',                                 11, 33, 6,  7, 5, 2),
('PENDING-039',       '512.5 STR',   'Introduction to Linear Algebra',                             5, 34, 6, 15, 5, 2),
('PENDING-040',       '511.1 ROS',   'Discrete Mathematics and Its Applications',                  8, 35, 6,  3, 6, 1),
('PENDING-041',       '511.1 EPP',   'Discrete Mathematics with Applications',                     5, 36, 6, 10, 6, 1),
('PENDING-042',       '519.2 ROS',   'A First Course in Probability',                             10, 37, 6,  1, 6, 2),
('PENDING-043',       '519.5 WAL',   'Probability and Statistics for Engineers and Scientists',    9, 38, 6,  1, 6, 2),
-- Digital Logic & Architecture (44-47)
('PENDING-044',       '621.39 MAN',  'Digital Design',                                             6, 39, 7,  1, 7, 1),
('PENDING-045',       '621.39 FLO',  'Digital Fundamentals',                                      11, 40, 7,  1, 7, 1),
('PENDING-046',       '004.22 PAT',  'Computer Organization and Design',                           6, 41, 7, 14, 4, 1),
('PENDING-047',       '004.22 BRY',  'Computer Systems: A Programmer''s Perspective',              3, 42, 7,  1, 4, 1),
-- English & Humanities (48-50)
('PENDING-048',       '428.2 MUR',   'English Grammar in Use',                                     5, 43, 8,  9, 8, 1),
('PENDING-049',       '651.7 MUR',   'Effective Business Communications',                          7, 44, 8,  3, 8, 2),
('PENDING-050',       '954.91 RAB',  'Pakistan Studies',                                           1, 45, 8, 13, 8, 3);

-- 11. BOOK_BATCH (IDs 1-3)
INSERT INTO BOOK_BATCH (Supplier_Name, Arrival_Date) VALUES
('Ilmi Book House',  '2025-10-15'),
('Ferozsons Lahore', '2026-02-20'),
('Paramount Books',  '2026-08-10');

-- 12. BOOK_COPY (65 Physical Copies: IDs 1-50 one per book, IDs 51-65 extra shelf copies)
INSERT INTO BOOK_COPY (Accession_No, Book_ID, Batch_ID, Purchase_Price, Status) VALUES
('93576',  1, 1,  850.00, 'Issued'),
('55609',  2, 1,  950.00, 'Available'),
('60003',  3, 1, 1200.00, 'Available'),
('60004',  4, 1, 1350.00, 'Reference'),
('60005',  5, 1, 1150.00, 'Available'),
('60006',  6, 1, 1400.00, 'Available'),
('60007',  7, 1, 1280.00, 'Available'),
('60008',  8, 1,  900.00, 'Issued'),
('60009',  9, 1, 1600.00, 'Available'),
('60010', 10, 1, 1100.00, 'Available'),
('60011', 11, 1, 1150.00, 'Available'),
('60012', 12, 1, 1350.00, 'Available'),
('60013', 13, 1,  650.00, 'Available'),
('60014', 14, 1, 1400.00, 'Available'),
('60015', 15, 1, 1500.00, 'Available'),
('60016', 16, 1, 1350.00, 'Available'),
('60017', 17, 1, 1050.00, 'Available'),
('60018', 18, 1, 1650.00, 'Available'),
('60019', 19, 1, 2200.00, 'Reference'),
('60020', 20, 1, 1750.00, 'Available'),
('60021', 21, 1, 1100.00, 'Available'),
('60022', 22, 1, 1250.00, 'Available'),
('60023', 23, 1, 1300.00, 'Available'),
('60024', 24, 1, 1300.00, 'Issued'),
('60025', 25, 1, 1250.00, 'Available'),
('60026', 26, 2, 1180.00, 'Available'),
('60027', 27, 2, 1380.00, 'Available'),
('60028', 28, 2, 1290.00, 'Available'),
('60029', 29, 2, 1220.00, 'Available'),
('60030', 30, 2, 1300.00, 'Available'),
('60031', 31, 2, 1120.00, 'Issued'),
('60032', 32, 2, 1240.00, 'Available'),
('60033', 33, 2, 1480.00, 'Available'),
('60034', 34, 2, 1420.00, 'Available'),
('60035', 35, 2, 1390.00, 'Available'),
('60036', 36, 2, 1450.00, 'Available'),
('60037', 37, 2, 1550.00, 'Available'),
('60038', 38, 2, 1100.00, 'Available'),
('60039', 39, 2, 1600.00, 'Available'),
('60040', 40, 2, 1200.00, 'Issued'),
('60041', 41, 2, 1320.00, 'Available'),
('60042', 42, 2, 1080.00, 'Available'),
('60043', 43, 2, 1150.00, 'Available'),
('60044', 44, 2,  950.00, 'Reference'),
('60045', 45, 2, 1020.00, 'Available'),
('60046', 46, 2, 1480.00, 'Available'),
('60047', 47, 2, 1520.00, 'Available'),
('60048', 48, 2,  650.00, 'Available'),
('60049', 49, 2,  720.00, 'Available'),
('60050', 50, 2,  450.00, 'Reference'),
-- Extra copies in later batches (different Purchase_Price on the same title)
('55610',  2, 1,  950.00, 'Available'),
('60052',  1, 2,  890.00, 'Available'),
('60053',  3, 2, 1250.00, 'Available'),
('60054',  3, 3, 1300.00, 'Available'),
('60055',  8, 2,  950.00, 'Available'),
('60056', 14, 3, 1450.00, 'Available'),
('60057', 17, 3, 1100.00, 'Available'),
('60058', 19, 2, 2400.00, 'Available'),
('60059', 24, 2, 1350.00, 'Available'),
('60060', 27, 3, 1400.00, 'Available'),
('60061', 31, 2, 1150.00, 'Available'),
('60062', 36, 2, 1500.00, 'Available'),
('60063', 40, 3, 1280.00, 'Available'),
('60064', 44, 2,  980.00, 'Available'),
('60065', 50, 3,  480.00, 'Available');

-- 13. ISSUE_RECORD (IDs 1-10: 5 active loans + 5 returned loans)
INSERT INTO ISSUE_RECORD (Member_ID, Copy_ID, Issued_By_Staff_ID, Issue_Date, Due_Date, Return_Date) VALUES
-- Active loans (matches Status = 'Issued' on Copies 1, 8, 24, 31, 40)
(1,  1, 1, '2026-12-01', '2026-12-15', NULL),        -- 1: Ali (overdue)
(3,  8, 2, '2026-12-18', '2027-01-01', NULL),        -- 2: Ayesha (active)
(4, 24, 2, '2026-12-10', '2026-12-24', NULL),        -- 3: Bilal (overdue)
(2, 31, 1, '2026-12-05', '2027-01-04', NULL),        -- 4: Dr. Usman (30-day faculty loan)
(5, 40, 3, '2026-12-20', '2027-01-03', NULL),        -- 5: Hira (active)
-- Returned loans
(3,  2, 1, '2026-11-01', '2026-11-15', '2026-11-14'),-- 6: on time
(4, 13, 2, '2026-10-10', '2026-10-24', '2026-10-29'),-- 7: 5 days late -> Unpaid Rs. 250
(5, 27, 3, '2026-10-01', '2026-10-15', '2026-10-18'),-- 8: 3 days late -> Paid Rs. 150
(7, 36, 1, '2026-11-01', '2026-12-01', '2026-11-28'),-- 9: on time (faculty)
(1, 51, 2, '2026-09-10', '2026-09-24', '2026-09-26');-- 10: 2 days late -> Paid Rs. 100

-- 14. FINE (1:0..1 on late returns)
INSERT INTO FINE (Issue_ID, Fine_Amount, Paid_Status) VALUES
(7,  250.00, 'Unpaid'),
(8,  150.00, 'Paid'),
(10, 100.00, 'Paid');
GO