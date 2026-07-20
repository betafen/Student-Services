-- ============================================================
-- TASK 5: DML OPERATIONS

-- 5a: INSERT test data into all 18 tables
-- 5b: SELECT queries
-- 5c: UPDATE and DELETE operations
-- 5d: JOIN queries
-- 5e: Aggregate functions

-- TASK 5a: INSERT TEST DATA


-- TABLE 1: Departments

INSERT INTO Departments (name, location, head_of_dept) VALUES
('Computer Science',       'Block A', 'Mr. Kamau'),
('Business Studies',       'Block B', 'Ms. Wanjiku'),
('Electrical Engineering', 'Block C', 'Mr. Otieno'),
('Civil Engineering',      'Block D', 'Ms. Achieng'),
('Fashion and Design',     'Block E', 'Mrs. Njeri'),
('Information Technology', 'Block F', 'Mr. Mutua'),
('Hospitality Management', 'Block G', 'Ms. Auma'),
('Automotive Engineering', 'Block H', 'Mr. Kipchoge'),
('Applied Sciences',       'Block I', 'Dr. Waweru'),
('Media and Communication','Block J', 'Ms. Adhiambo');

-- TABLE 2: Courses
-- course_type restricted to diploma, certificate, or artisan

INSERT INTO Courses (course_name, course_type, department_id) VALUES
('Diploma in Computer Science',         'diploma',     6),
('Certificate in Computer Science',     'certificate', 6),
('Artisan in Computer Repair',          'artisan',     6),
('Diploma in Business Management',      'diploma',     7),
('Certificate in Accounting',           'certificate', 7),
('Diploma in Electrical Engineering',   'diploma',     8),
('Certificate in Electrical Installation','certificate',8),
('Diploma in Civil Engineering',        'diploma',     9),
('Certificate in Fashion Design',       'certificate', 10),
('Diploma in Information Technology',   'diploma',     6);


-- TABLE 3: Modules
-- diploma=3 modules, certificate=2, artisan=1

INSERT INTO Modules (module_code, module_name, module_number, course_id) VALUES
('DCS-M1','Fundamentals of Computer Science', 1, 1),
('DCS-M2','Intermediate Computer Science',    2, 1),
('DCS-M3','Advanced Computer Science',        3, 1),
('CCS-M1','Core Computing Skills',            1, 2),
('CCS-M2','Applied Computing Skills',         2, 2),
('ACR-M1','Computer Repair Basics',           1, 3),
('DBM-M1','Introduction to Business',         1, 4),
('DBM-M2','Business Operations',              2, 4),
('DBM-M3','Strategic Management',             3, 4),
('CAC-M1','Fundamentals of Accounting',       1, 5);


-- TABLE 4: Subjects
-- hours_per_week must be between 2 and 6

INSERT INTO Subjects (subject_code, subject_name, module_id, hours_per_week) VALUES
('DCS-M1-S01','Introduction to Programming', 1, 4),
('DCS-M1-S02','Computer Hardware',           1, 3),
('DCS-M1-S03','Database Management',         1, 4),
('DCS-M2-S01','Web Development',             2, 5),
('DCS-M2-S02','Networking Basics',           2, 3),
('DCS-M3-S01','Cybersecurity',               3, 4),
('DCS-M3-S02','Software Engineering',        3, 4),
('CCS-M1-S01','Office Applications',         4, 3),
('CCS-M1-S02','Basic Programming',           4, 4),
('DBM-M1-S01','Principles of Management',    7, 2);


-- TABLE 5: Classes
-- One class per course per intake

INSERT INTO Classes (class_name, intake_year, intake_month, course_id) VALUES
('DCS-2024-JAN', 2024, 'January',   1),
('DCS-2024-SEP', 2024, 'September', 1),
('CCS-2024-JAN', 2024, 'January',   2),
('ACR-2024-JAN', 2024, 'January',   3),
('DBM-2024-JAN', 2024, 'January',   4),
('DCS-2025-JAN', 2025, 'January',   1),
('CCS-2025-SEP', 2025, 'September', 2),
('DBM-2025-JAN', 2025, 'January',   4),
('CAC-2024-SEP', 2024, 'September', 5),
('DIT-2024-JAN', 2024, 'January',  10);


-- TABLE 6: Lecturers
-- has_extra_role: 1=has extra role (fewer hours), 0=no extra role

INSERT INTO Lecturers (first_name, last_name, email, phone, specialty, has_extra_role, department_id) VALUES
('James',  'Mwangi',   'j.mwangi@pcktti.ac.ke',   '0712345678', 'Programming',          0, 6),
('Alice',  'Wambui',   'a.wambui@pcktti.ac.ke',   '0723456789', 'Networking',           1, 6),
('Peter',  'Odhiambo', 'p.odhiambo@pcktti.ac.ke', '0734567890', 'Databases',            0, 6),
('Grace',  'Muthoni',  'g.muthoni@pcktti.ac.ke',  '0745678901', 'Cybersecurity',        0, 6),
('Samuel', 'Kariuki',  's.kariuki@pcktti.ac.ke',  '0756789012', 'Hardware',             1, 6),
('Esther', 'Adhiambo', 'e.adhiambo@pcktti.ac.ke', '0767890123', 'Web Development',      0, 6),
('David',  'Njoroge',  'd.njoroge@pcktti.ac.ke',  '0778901234', 'Management',           0, 7),
('Mary',   'Aoko',     'm.aoko@pcktti.ac.ke',     '0789012345', 'Accounting',           0, 7),
('John',   'Kimani',   'j.kimani@pcktti.ac.ke',   '0790123456', 'Electrical Engineering',1,8),
('Faith',  'Wanjiru',  'f.wanjiru@pcktti.ac.ke',  '0701234567', 'Civil Engineering',    0, 9);


-- TABLE 7: Students
-- gender must be Male, Female, or Other (CHECK constraint)
-- enrollment_status: in session, on attachment, or completed
-- UNIQUE constraint on first_name + last_name + date_of_birth

INSERT INTO Students (first_name, last_name, date_of_birth, gender, address, phone, email, academic_background, enrollment_status, class_id) VALUES
('Brian',    'Otieno',  '2002-03-15', 'Male',   'Nairobi',  '0712000001', 'b.otieno@gmail.com',  'KCSE 2021', 'in session',    1),
('Catherine','Mwangi',  '2001-07-22', 'Female', 'Nakuru',   '0712000002', 'c.mwangi@gmail.com',  'KCSE 2020', 'in session',    1),
('Dennis',   'Kamau',   '2003-01-10', 'Male',   'Mombasa',  '0712000003', 'd.kamau@gmail.com',   'KCSE 2022', 'in session',    2),
('Elaine',   'Achieng', '2002-11-05', 'Female', 'Kisumu',   '0712000004', 'e.achieng@gmail.com', 'KCSE 2021', 'on attachment', 1),
('Felix',    'Njuguna', '2001-05-30', 'Male',   'Thika',    '0712000005', 'f.njuguna@gmail.com', 'KCSE 2020', 'on attachment', 1),
('Grace',    'Wanjiku', '2003-09-18', 'Female', 'Eldoret',  '0712000006', 'g.wanjiku@gmail.com', 'KCSE 2022', 'in session',    3),
('Henry',    'Oduya',   '2002-02-28', 'Male',   'Nairobi',  '0712000007', 'h.oduya@gmail.com',   'KCSE 2021', 'in session',    4),
('Irene',    'Muthoni', '2001-08-14', 'Female', 'Naivasha', '0712000008', 'i.muthoni@gmail.com', 'KCSE 2020', 'completed',     3),
('James',    'Opiyo',   '2003-04-03', 'Male',   'Nyeri',    '0712000009', 'j.opiyo@gmail.com',   'KCSE 2022', 'on attachment', 5),
('Karen',    'Njeri',   '2002-12-25', 'Female', 'Meru',     '0712000010', 'k.njeri@gmail.com',   'KCSE 2021', 'in session',    5),
('Larry',    'Bett',    '2001-06-19', 'Male',   'Kericho',  '0712000011', 'l.bett@gmail.com',    'KCSE 2020', 'on attachment', 2),
('Monica',   'Atieno',  '2003-03-07', 'Female', 'Siaya',    '0712000012', 'm.atieno@gmail.com',  'KCSE 2022', 'in session',    6);


-- TABLE 8: Firms
-- Companies hosting students on attachment

INSERT INTO Firms (firm_name, location, contact_person, phone, email) VALUES
('Safaricom PLC',               'Nairobi', 'Mr. Gitonga',  '0720000001', 'hr@safaricom.co.ke'),
('Kenya Power',                 'Nairobi', 'Ms. Adhiambo', '0720000002', 'hr@kplc.co.ke'),
('Equity Bank',                 'Nairobi', 'Mr. Mwenda',   '0720000003', 'hr@equitybank.co.ke'),
('Nation Media Group',          'Nairobi', 'Ms. Kamau',    '0720000004', 'hr@nmg.co.ke'),
('Kenya Airways',               'Nairobi', 'Mr. Odhiambo', '0720000005', 'hr@kenya-airways.com'),
('KCB Bank',                    'Nairobi', 'Ms. Wanjiru',  '0720000006', 'hr@kcbgroup.com'),
('Cooperative Bank',            'Nairobi', 'Mr. Njoroge',  '0720000007', 'hr@co-opbank.co.ke'),
('Kenya Revenue Authority',     'Nairobi', 'Ms. Achieng',  '0720000008', 'hr@kra.go.ke'),
('Kenya Broadcasting Corporation','Nairobi','Mr. Otieno',  '0720000009', 'hr@kbc.co.ke'),
('East African Breweries',      'Nairobi', 'Ms. Muthoni',  '0720000010', 'hr@eabl.com');


-- TABLE 9: WorkloadAllocations
-- HOD assigns lecturers to subjects in specific classes

INSERT INTO WorkloadAllocations (lecturer_id, subject_id, class_id, term, academic_year, hours_allocated) VALUES
(1, 1, 1, 1, '2024/2025', 4),
(2, 2, 1, 1, '2024/2025', 3),
(3, 3, 1, 1, '2024/2025', 4),
(4, 6, 3, 1, '2024/2025', 4),
(5, 2, 2, 1, '2024/2025', 3),
(6, 4, 2, 2, '2024/2025', 5),
(1, 9, 3, 1, '2024/2025', 4),
(7,10, 5, 1, '2024/2025', 2),
(3, 3, 3, 1, '2024/2025', 4),
(2, 5, 2, 2, '2024/2025', 3);


-- TABLE 10: Assessments
-- CAT scores 0-20, exam score 0-60 (enforced by CHECK constraints)

INSERT INTO Assessments (student_id, subject_id, term, academic_year, cat1_score, cat2_score, exam_score, attendance_pct) VALUES
(1,  1, 1, '2024/2025', 18.0, 16.5, 52.0, 88.0),
(1,  2, 1, '2024/2025', 15.0, 17.0, 45.0, 78.0),
(1,  3, 1, '2024/2025', 19.0, 18.0, 55.0, 92.0),
(2,  1, 1, '2024/2025', 14.0, 13.5, 40.0, 76.0),
(2,  2, 1, '2024/2025', 16.0, 15.0, 48.0, 80.0),
(3,  1, 1, '2024/2025', 12.0, 11.0, 35.0, 70.0),
(4,  1, 1, '2024/2025', 17.0, 18.0, 50.0, 90.0),
(5,  1, 1, '2024/2025', 20.0, 19.0, 58.0, 95.0),
(5,  3, 1, '2024/2025', 18.0, 17.0, 54.0, 88.0),
(6,  8, 1, '2024/2025', 15.0, 14.0, 42.0, 82.0),
(7,  1, 1, '2024/2025', 13.0, 12.0, 38.0, 75.0),
(9, 10, 1, '2024/2025', 16.0, 17.0, 46.0, 85.0),
(10,10, 1, '2024/2025', 18.0, 19.0, 53.0, 91.0);


-- TABLE 11: Attachments
-- Tracks student industry placements

INSERT INTO Attachments (student_id, firm_id, start_date, end_date, attachment_type, status) VALUES
(4,  1, '2024-09-01', '2025-02-28', 'attachment', 'ongoing'),
(11, 2, '2024-09-01', '2025-02-28', 'attachment', 'ongoing'),
(8,  3, '2023-09-01', '2024-02-28', 'internship', 'completed'),
(5,  4, '2024-09-01', '2025-02-28', 'attachment', 'ongoing'),
(4,  5, '2023-03-01', '2023-08-31', 'attachment', 'completed'),
(11, 6, '2023-03-01', '2023-08-31', 'attachment', 'completed'),
(8,  7, '2022-09-01', '2023-02-28', 'internship', 'completed'),
(5,  8, '2023-09-01', '2024-02-28', 'attachment', 'completed'),
(4,  9, '2022-03-01', '2022-08-31', 'attachment', 'completed'),
(11,10, '2022-09-01', '2023-02-28', 'attachment', 'completed');


-- TABLE 12: Hostels
-- gender_type restricted to Male, Female, or Mixed

INSERT INTO Hostels (hostel_name, gender_type) VALUES
('Sunrise Hostel',  'Male'),
('Maendeleo Hostel','Female'),
('Unity Hostel',    'Mixed'),
('Tumaini Hostel',  'Male'),
('Amani Hostel',    'Female'),
('Furaha Hostel',   'Mixed'),
('Imara Hostel',    'Male'),
('Neema Hostel',    'Female'),
('Pamoja Hostel',   'Mixed'),
('Nguvu Hostel',    'Male');


-- TABLE 13: HostelRooms
-- Individual rooms within each hostel block

INSERT INTO HostelRooms (hostel_id, room_number, capacity) VALUES
(1, '101', 2), (1, '102', 2), (1, '103', 3),
(2, '201', 2), (2, '202', 2), (2, '203', 3),
(3, '301', 2), (3, '302', 4),
(4, '401', 2), (4, '402', 3);


-- TABLE 14: HostelAllocations

INSERT INTO HostelAllocations (student_id, room_id, term, academic_year, payment_confirmed) VALUES
(1,  1, 1, '2024/2025', 1),
(3,  2, 1, '2024/2025', 1),
(5,  3, 1, '2024/2025', 1),
(2,  4, 1, '2024/2025', 1),
(6,  5, 1, '2024/2025', 1),
(7,  7, 1, '2024/2025', 1),
(9,  8, 1, '2024/2025', 1),
(10, 9, 1, '2024/2025', 0),
(12, 6, 1, '2024/2025', 1),
(8, 10, 1, '2024/2025', 1);


-- TABLE 15: Clubs

INSERT INTO Clubs (club_name, patron_id, chairperson_id, founding_year, active) VALUES
('Programming Club',     1, 1,    2020, 1),
('Debate Club',          2, 2,    2019, 1),
('Football Club',        5, 3,    2018, 1),
('Music Club',           6, 5,    2021, 1),
('Environmental Club',   4, NULL, 2022, 1),
('Chess Club',           3, NULL, 2020, 0),
('Drama Club',           7, 6,    2021, 1),
('Science Club',         8, 7,    2022, 1),
('Entrepreneurship Club',9, 9,    2023, 1),
('Sports Club',         10, 10,   2019, 1);


-- TABLE 16: ClubMemberships

INSERT INTO ClubMemberships (student_id, club_id, year_joined) VALUES
(1,  1, 2024), (2,  1, 2024), (3,  1, 2024),
(1,  2, 2024), (4,  2, 2024),
(5,  3, 2024), (7,  3, 2024), (3,  3, 2024),
(2,  4, 2024), (6,  4, 2024), (9,  4, 2024),
(10, 1, 2024), (11, 2, 2024), (12, 3, 2024);


-- TABLE 17: Fees

INSERT INTO Fees (student_id, amount_billed, amount_paid, term, academic_year, payment_date) VALUES
(1,  45000, 45000, 1, '2024/2025', '2024-01-15'),
(2,  45000, 30000, 1, '2024/2025', '2024-01-20'),
(3,  45000, 45000, 1, '2024/2025', '2024-01-10'),
(4,  45000, 20000, 1, '2024/2025', '2024-01-18'),
(5,  45000, 45000, 1, '2024/2025', '2024-01-12'),
(6,  38000, 38000, 1, '2024/2025', '2024-01-14'),
(7,  30000, 10000, 1, '2024/2025', '2024-01-16'),
(8,  38000, 38000, 1, '2024/2025', '2024-01-11'),
(9,  45000, 45000, 1, '2024/2025', '2024-01-09'),
(10, 45000, 45000, 1, '2024/2025', '2024-01-13'),
(11, 45000, 45000, 1, '2024/2025', '2024-01-08'),
(12, 38000, 25000, 1, '2024/2025', '2024-01-17');


-- TABLE 18: SupplementaryExams

INSERT INTO SupplementaryExams (student_id, subject_id, term, academic_year, supp_score, fee_paid) VALUES
(3,  1, 1, '2024/2025', 38.0, 1),
(7,  1, 1, '2024/2025', 40.0, 1),
(2,  1, 1, '2024/2025', NULL, 0),
(6,  8, 1, '2024/2025', 32.0, 1),
(9, 10, 1, '2024/2025', 45.0, 1),
(10,10, 1, '2024/2025', NULL, 0),
(1,  2, 1, '2024/2025', 36.0, 1),
(4,  1, 1, '2024/2025', 42.0, 1),
(5,  3, 1, '2024/2025', NULL, 0),
(12, 3, 1, '2024/2025', 39.0, 1);


-- TASK 5b: SELECT QUERIES


-- 5b(i): All students whose first name starts with 'B'

SELECT student_id, first_name, last_name, enrollment_status
FROM Students
WHERE first_name LIKE 'B%';
-- ------------------------------------------------------------
-- 5b(ii): Departments located in Block A

SELECT department_id, name, location, head_of_dept
FROM Departments
WHERE location = 'Block A';

-- ------------------------------------------------------------
-- 5b(iii): Students in class DCS-2024-JAN

SELECT s.student_id, s.first_name, s.last_name,
       s.enrollment_status, c.class_name
FROM Students s
JOIN Classes c ON s.class_id = c.class_id
WHERE c.class_name = 'DCS-2024-JAN';


-- 5b(iv): Clubs with no members

SELECT c.club_id, c.club_name, c.founding_year
FROM Clubs c
LEFT JOIN ClubMemberships cm ON c.club_id = cm.club_id
WHERE cm.club_id IS NULL;


-- TASK 5c: UPDATE AND DELETE OPERATIONS


-- 5c(i): Update a user's contact details

UPDATE Students
SET phone = '0799000001',
    email = 'brian.otieno.updated@gmail.com'
WHERE student_id = 1;

-- Verify the update
SELECT student_id, first_name, last_name, phone, email
FROM Students WHERE student_id = 1;


-- 5c(ii): Update enrollment status from in session to on attachment

UPDATE Students
SET enrollment_status = 'on attachment'
WHERE student_id = 9;

-- Verify the update
SELECT student_id, first_name, last_name, enrollment_status
FROM Students WHERE student_id = 9;


-- 5c(iii): Change a club's chairperson

UPDATE Clubs
SET chairperson_id = 4
WHERE club_id = 1;

-- Verify the update
SELECT c.club_id, c.club_name,
       s.first_name, s.last_name AS chairperson
FROM Clubs c
JOIN Students s ON c.chairperson_id = s.student_id
WHERE c.club_id = 1;


-- 5c(iv): Deregister clubs with no members
-- Subquery finds clubs with no memberships
-- AND active = 1 prevents processing already deregistered clubs

UPDATE Clubs
SET active = 0
WHERE club_id IN (
    SELECT c.club_id
    FROM Clubs c
    LEFT JOIN ClubMemberships cm ON c.club_id = cm.club_id
    WHERE cm.club_id IS NULL
)
AND active = 1;

-- Verify the update
SELECT club_id, club_name, active
FROM Clubs
ORDER BY active DESC;


-- TASK 5d: JOIN QUERIES



-- 5d(i): Lecturers and the subjects they teach
-- Four tables joined: WorkloadAllocations, Lecturers,
-- Subjects, Classes

SELECT
    l.first_name, l.last_name,
    s.subject_name,
    c.class_name,
    wa.term,
    wa.academic_year,
    wa.hours_allocated
FROM WorkloadAllocations wa
JOIN Lecturers l ON wa.lecturer_id = l.lecturer_id
JOIN Subjects  s ON wa.subject_id  = s.subject_id
JOIN Classes   c ON wa.class_id    = c.class_id
ORDER BY l.last_name;


-- 5d(ii): Clubs with their patrons and chairpersons
SELECT
    cl.club_name,
    cl.founding_year,
    cl.active,
    CONCAT(l.first_name, ' ', l.last_name) AS patron,
    CONCAT(s.first_name, ' ', s.last_name) AS chairperson
FROM Clubs cl
LEFT JOIN Lecturers l ON cl.patron_id      = l.lecturer_id
LEFT JOIN Students  s ON cl.chairperson_id = s.student_id
ORDER BY cl.club_name;


-- 5d(iii): Students in DCS-2024-JAN with hostel details

SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.enrollment_status,
    h.hostel_name,
    hr.room_number,
    ha.term,
    ha.academic_year,
    ha.payment_confirmed
FROM Students s
JOIN Classes c ON s.class_id = c.class_id
LEFT JOIN HostelAllocations ha ON s.student_id = ha.student_id
LEFT JOIN HostelRooms hr       ON ha.room_id   = hr.room_id
LEFT JOIN Hostels h            ON hr.hostel_id = h.hostel_id
WHERE c.class_name = 'DCS-2024-JAN';

-- 5d(iv): Students attached at the same firm for same period

SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    f.firm_name,
    a.start_date,
    a.end_date,
    a.attachment_type,
    a.status
FROM Attachments a
JOIN Students s ON a.student_id = s.student_id
JOIN Firms    f ON a.firm_id    = f.firm_id
WHERE f.firm_name = 'Safaricom PLC'
AND a.start_date  = '2024-09-01';


-- TASK 5e: AGGREGATE FUNCTIONS

-- 5e(i): Total number of students per course
-- GROUP BY groups rows by course before COUNT runs

SELECT
    co.course_name,
    COUNT(s.student_id) AS total_students
FROM Courses co
JOIN Classes  cl ON co.course_id  = cl.course_id
JOIN Students s  ON cl.class_id   = s.class_id
GROUP BY co.course_id, co.course_name
ORDER BY total_students DESC;

-- 5e(ii): Average grades per department (Term 1, 2024/2025)

SELECT
    d.name AS department,
    co.course_name,
    a.term,
    a.academic_year,
    ROUND(AVG(a.cat1_score + a.cat2_score + a.exam_score), 2)
        AS avg_total_marks
FROM Assessments a
JOIN Students    s  ON a.student_id     = s.student_id
JOIN Classes     cl ON s.class_id       = cl.class_id
JOIN Courses     co ON cl.course_id     = co.course_id
JOIN Departments d  ON co.department_id = d.department_id
WHERE a.term = 1 AND a.academic_year = '2024/2025'
GROUP BY d.department_id, d.name, co.course_id,
         co.course_name, a.term, a.academic_year
ORDER BY d.name;


-- 5e(iii): Membership per club per year
-- GROUP BY both club and year for correct grouping

SELECT
    c.club_name,
    cm.year_joined,
    COUNT(cm.student_id) AS member_count
FROM ClubMemberships cm
JOIN Clubs c ON cm.club_id = c.club_id
GROUP BY c.club_id, c.club_name, cm.year_joined
ORDER BY c.club_name, cm.year_joined;

-- 5e(iv): Total marks per subject for Brian Otieno

SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    sub.subject_name,
    a.term,
    a.academic_year,
    a.cat1_score,
    a.cat2_score,
    a.exam_score,
    (a.cat1_score + a.cat2_score + a.exam_score) AS total_marks,
    CASE
        WHEN (a.cat1_score + a.cat2_score + a.exam_score) >= 60
        THEN 'Pass'
        ELSE 'Fail'
    END AS result
FROM Assessments a
JOIN Students s   ON a.student_id  = s.student_id
JOIN Subjects sub ON a.subject_id  = sub.subject_id
WHERE s.first_name = 'Brian'
AND s.last_name    = 'Otieno'
AND a.term         = 1
AND a.academic_year = '2024/2025';

-- 5e(v): Students currently on attachment per department

SELECT
    d.name AS department,
    COUNT(s.student_id) AS students_on_attachment
FROM Students s
JOIN Classes     cl ON s.class_id       = cl.class_id
JOIN Courses     co ON cl.course_id     = co.course_id
JOIN Departments d  ON co.department_id = d.department_id
WHERE s.enrollment_status = 'on attachment'
GROUP BY d.department_id, d.name
ORDER BY students_on_attachment DESC;

-- 5e(vi): Attachment completion rates per course

SELECT
    co.course_name,
    COUNT(a.attachment_id) AS total_attachments,
    SUM(CASE WHEN a.status = 'completed' THEN 1 ELSE 0 END)
        AS completed,
    SUM(CASE WHEN a.status = 'ongoing' THEN 1 ELSE 0 END)
        AS ongoing,
    ROUND(
        100.0 * SUM(CASE WHEN a.status='completed' THEN 1 ELSE 0 END)
        / COUNT(a.attachment_id), 1
    ) AS completion_percentage
FROM Attachments a
JOIN Students s  ON a.student_id = s.student_id
JOIN Classes  cl ON s.class_id   = cl.class_id
JOIN Courses  co ON cl.course_id = co.course_id
GROUP BY co.course_id, co.course_name
ORDER BY completion_percentage DESC;

-- 5e(vii): Hostel occupancy rates by term

SELECT
    h.hostel_name,
    ha.term,
    ha.academic_year,
    COUNT(ha.student_id)  AS occupied_rooms,
    SUM(hr.capacity)      AS total_capacity,
    ROUND(
        100.0 * COUNT(ha.student_id) / SUM(hr.capacity), 1
    ) AS occupancy_percentage
FROM HostelRooms hr
JOIN Hostels h ON hr.hostel_id = h.hostel_id
LEFT JOIN HostelAllocations ha ON hr.room_id = ha.room_id
WHERE ha.term IS NOT NULL
GROUP BY h.hostel_id, h.hostel_name, ha.term, ha.academic_year
ORDER BY occupancy_percentage DESC;

-- 5e(viii): Club participation trends over multiple years

SELECT
    cm.year_joined,
    COUNT(cm.membership_id)       AS total_memberships,
    COUNT(DISTINCT cm.student_id) AS unique_students,
    COUNT(DISTINCT cm.club_id)    AS clubs_active
FROM ClubMemberships cm
GROUP BY cm.year_joined
ORDER BY cm.year_joined ASC;

-- 5e(ix): Lecturer workload summary per term

SELECT
    CONCAT(l.first_name, ' ', l.last_name) AS lecturer_name,
    d.name                                  AS department,
    l.has_extra_role,
    wa.term,
    wa.academic_year,
    COUNT(wa.subject_id)                    AS subjects_taught,
    SUM(wa.hours_allocated)                 AS total_hours
FROM WorkloadAllocations wa
JOIN Lecturers   l ON wa.lecturer_id   = l.lecturer_id
JOIN Departments d ON l.department_id  = d.department_id
GROUP BY l.lecturer_id, l.first_name, l.last_name,
         d.name, l.has_extra_role, wa.term, wa.academic_year
ORDER BY total_hours DESC;
