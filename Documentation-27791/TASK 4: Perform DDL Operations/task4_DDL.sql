-- TASK 4a & 4b(i)(ii): CREATE ALL TABLES WITH PRIMARY KEYS
-- AND FOREIGN KEYS

-- TABLE 1: Departments
-- Stores academic departments within the institution.
-- Task 4a, Task 4b(i)

CREATE TABLE Departments (
    department_id INT NOT NULL AUTO_INCREMENT,
    name          VARCHAR(100) NOT NULL,
    location      VARCHAR(50) NOT NULL,
    head_of_dept  VARCHAR(100) NOT NULL,
    PRIMARY KEY (department_id)
);


-- TABLE 2: Courses
-- Stores courses offered by the institution.
-- course_type is restricted to diploma, certificate, or artisan
-- as stated in the assessment requirements.
-- Task 4a, Task 4b(i), Task 4b(ii)

CREATE TABLE Courses (
    course_id     INT NOT NULL AUTO_INCREMENT,
    course_name   VARCHAR(150) NOT NULL,
    course_type   ENUM('diploma','certificate','artisan') NOT NULL,
    department_id INT NOT NULL,
    PRIMARY KEY (course_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- TABLE 3: Modules
-- Each course has modules: diploma=3, certificate=2, artisan=1.
-- module_code must be unique across all modules.
-- Task 4a, Task 4b(i), Task 4b(ii)

CREATE TABLE Modules (
    module_id     INT NOT NULL AUTO_INCREMENT,
    module_code   VARCHAR(20) NOT NULL,
    module_name   VARCHAR(150) NOT NULL,
    module_number INT NOT NULL,
    course_id     INT NOT NULL,
    PRIMARY KEY (module_id),
    UNIQUE (module_code),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);


-- TABLE 4: Subjects
-- Subjects are tied to specific modules.
-- Subject codes incorporate module codes as required by
-- the assessment (e.g. DCS-M1-S01).
-- hours_per_week must be between 2 and 6 per the assessment.
-- Task 4a, Task 4b(i), Task 4b(ii)

CREATE TABLE Subjects (
    subject_id     INT NOT NULL AUTO_INCREMENT,
    subject_code   VARCHAR(30) NOT NULL,
    subject_name   VARCHAR(150) NOT NULL,
    module_id      INT NOT NULL,
    hours_per_week INT NOT NULL,
    PRIMARY KEY (subject_id),
    UNIQUE (subject_code),
    FOREIGN KEY (module_id) REFERENCES Modules(module_id)
);

-- ADD CHECK constraint on hours_per_week (2 to 6 hours)
-- Task 4b (data integrity constraint)
ALTER TABLE Subjects
ADD CONSTRAINT chk_hours CHECK (hours_per_week BETWEEN 2 AND 6);


-- TABLE 5: Classes
-- A class is tied to one course but can span multiple intakes.
-- Task 4a, Task 4b(i), Task 4b(ii)

CREATE TABLE Classes (
    class_id     INT NOT NULL AUTO_INCREMENT,
    class_name   VARCHAR(50) NOT NULL,
    intake_year  YEAR NOT NULL,
    intake_month VARCHAR(15) NOT NULL,
    course_id    INT NOT NULL,
    PRIMARY KEY (class_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);


-- TABLE 6: Lecturers
-- Teaching staff belonging to departments.
-- has_extra_role flag determines workload allocation:
-- 1 = has extra role (fewer hours), 0 = no extra role.
-- Task 4a, Task 4b(i), Task 4b(ii)

CREATE TABLE Lecturers (
    lecturer_id    INT NOT NULL AUTO_INCREMENT,
    first_name     VARCHAR(50) NOT NULL,
    last_name      VARCHAR(50) NOT NULL,
    email          VARCHAR(100) NOT NULL,
    phone          VARCHAR(20),
    specialty      VARCHAR(100) NOT NULL,
    has_extra_role TINYINT(1) NOT NULL DEFAULT 0,
    department_id  INT NOT NULL,
    PRIMARY KEY (lecturer_id),
    UNIQUE (email),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);


-- TABLE 7: Students
-- Core student records including personal details,
-- enrollment status, and class assignment.
-- Contains three specific Task 4b constraints:
-- 4b(iii): CHECK on gender
-- 4b(v): UNIQUE on first_name + last_name + date_of_birth
-- Task 4a, Task 4b(i), Task 4b(ii), Task 4b(iii),
--            Task 4b(v)

CREATE TABLE Students (
    student_id          INT NOT NULL AUTO_INCREMENT,
    first_name          VARCHAR(50) NOT NULL,
    last_name           VARCHAR(50) NOT NULL,
    date_of_birth       DATE NOT NULL,
    gender              VARCHAR(10) NOT NULL,
    address             VARCHAR(150),
    phone               VARCHAR(20),
    email               VARCHAR(100),
    academic_background TEXT,
    enrollment_status   VARCHAR(20) NOT NULL DEFAULT 'in session',
    class_id            INT NOT NULL,
    PRIMARY KEY (student_id),
    UNIQUE (first_name, last_name, date_of_birth),
    FOREIGN KEY (class_id) REFERENCES Classes(class_id)
);

-- ADD CHECK constraint on gender field
-- Restricts gender to Male, Female, or Other only.
-- Task 4b(iii)
ALTER TABLE Students
ADD CONSTRAINT chk_gender
CHECK (gender IN ('Male', 'Female', 'Other'));


-- TABLE 8: WorkloadAllocations
-- Records which lecturer teaches which subject in which class
-- for a specific term and academic year.
-- HODs use this to assign teaching responsibilities.
-- Task 4a, Task 4b(i), Task 4b(ii)

CREATE TABLE WorkloadAllocations (
    allocation_id   INT NOT NULL AUTO_INCREMENT,
    lecturer_id     INT NOT NULL,
    subject_id      INT NOT NULL,
    class_id        INT NOT NULL,
    term            INT NOT NULL,
    academic_year   VARCHAR(10) NOT NULL,
    hours_allocated INT NOT NULL,
    PRIMARY KEY (allocation_id),
    FOREIGN KEY (lecturer_id) REFERENCES Lecturers(lecturer_id),
    FOREIGN KEY (subject_id)  REFERENCES Subjects(subject_id),
    FOREIGN KEY (class_id)    REFERENCES Classes(class_id)
);


-- TABLE 9: Assessments
-- Stores CAT1, CAT2, and end of term exam scores per student
-- per subject per term.
-- Eligibility: 75% attendance and both CATs completed.
-- Task 4a, Task 4b(i), Task 4b(ii), Task 4b(iv)

CREATE TABLE Assessments (
    assessment_id  INT NOT NULL AUTO_INCREMENT,
    student_id     INT NOT NULL,
    subject_id     INT NOT NULL,
    term           INT NOT NULL,
    academic_year  VARCHAR(10) NOT NULL,
    cat1_score     DECIMAL(4,1),
    cat2_score     DECIMAL(4,1),
    exam_score     DECIMAL(4,1),
    attendance_pct DECIMAL(5,2),
    PRIMARY KEY (assessment_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id)
);

-- ADD CHECK constraints on assessment scores
-- CAT scores must be between 0 and 20.
-- End of term exam score must be between 0 and 60.
-- Task 4b(iv)
ALTER TABLE Assessments
ADD CONSTRAINT chk_cat1
CHECK (cat1_score BETWEEN 0 AND 20);

ALTER TABLE Assessments
ADD CONSTRAINT chk_cat2
CHECK (cat2_score BETWEEN 0 AND 20);

ALTER TABLE Assessments
ADD CONSTRAINT chk_exam
CHECK (exam_score BETWEEN 0 AND 60);

ALTER TABLE Assessments
ADD CONSTRAINT chk_attendance
CHECK (attendance_pct BETWEEN 0 AND 100);


-- TABLE 10: Firms
-- Companies that host students during industry attachments.
-- This is a parent table referenced by Attachments.
-- Task 4a, Task 4b(i)

CREATE TABLE Firms (
    firm_id        INT NOT NULL AUTO_INCREMENT,
    firm_name      VARCHAR(150) NOT NULL,
    location       VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    phone          VARCHAR(30),
    email          VARCHAR(100),
    PRIMARY KEY (firm_id)
);

-- TABLE 11: Attachments
-- Tracks student industry placements at firms.
-- Covers attachment, internship, employment, self-employment
-- as described in the assessment requirements.
-- Task 4a, Task 4b(i), Task 4b(ii)

CREATE TABLE Attachments (
    attachment_id   INT NOT NULL AUTO_INCREMENT,
    student_id      INT NOT NULL,
    firm_id         INT NOT NULL,
    start_date      DATE NOT NULL,
    end_date        DATE,
    attachment_type VARCHAR(20) NOT NULL,
    status          VARCHAR(20) NOT NULL DEFAULT 'ongoing',
    PRIMARY KEY (attachment_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (firm_id)    REFERENCES Firms(firm_id)
);

-- TABLE 12: Hostels
-- Accommodation blocks available at the institution.
-- gender_type restricted to Male, Female, or Mixed.
-- Task 4a, Task 4b(i)

CREATE TABLE Hostels (
    hostel_id   INT NOT NULL AUTO_INCREMENT,
    hostel_name VARCHAR(100) NOT NULL,
    gender_type VARCHAR(10) NOT NULL,
    PRIMARY KEY (hostel_id)
);

-- ADD CHECK constraint on gender_type
ALTER TABLE Hostels
ADD CONSTRAINT chk_gender_type
CHECK (gender_type IN ('Male', 'Female', 'Mixed'));

-- TABLE 13: HostelRooms
-- Individual rooms within each hostel block.
-- Task 4a, Task 4b(i), Task 4b(ii)

CREATE TABLE HostelRooms (
    room_id     INT NOT NULL AUTO_INCREMENT,
    hostel_id   INT NOT NULL,
    room_number VARCHAR(10) NOT NULL,
    capacity    INT NOT NULL,
    PRIMARY KEY (room_id),
    FOREIGN KEY (hostel_id) REFERENCES Hostels(hostel_id)
);


-- TABLE 14: HostelAllocations
-- Assigns students to hostel rooms.
-- Allocation only made after confirmed payment as per
-- assessment requirements.
-- UNIQUE on student_id ensures one room per student at a time.
-- Task 4a, Task 4b(i), Task 4b(ii)

CREATE TABLE HostelAllocations (
    allocation_id     INT NOT NULL AUTO_INCREMENT,
    student_id        INT NOT NULL,
    room_id           INT NOT NULL,
    term              INT NOT NULL,
    academic_year     VARCHAR(10) NOT NULL,
    payment_confirmed TINYINT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (allocation_id),
    UNIQUE (student_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (room_id)    REFERENCES HostelRooms(room_id)
);

-- TABLE 15: Clubs
-- Extracurricular clubs at the institution.
-- patron_id and chairperson_id are optional because a club
-- may exist before these roles are assigned.
-- active flag: 1=active, 0=deregistered.
-- Task 4a, Task 4b(i), Task 4b(ii)

CREATE TABLE Clubs (
    club_id        INT NOT NULL AUTO_INCREMENT,
    club_name      VARCHAR(100) NOT NULL,
    patron_id      INT,
    chairperson_id INT,
    founding_year  YEAR,
    active         TINYINT(1) DEFAULT 1,
    PRIMARY KEY (club_id),
    FOREIGN KEY (patron_id)      REFERENCES Lecturers(lecturer_id),
    FOREIGN KEY (chairperson_id) REFERENCES Students(student_id)
);


-- TABLE 16: ClubMemberships
-- Junction table handling the many-to-many relationship
-- between Students and Clubs.
-- One student can join many clubs, one club has many students.
-- UNIQUE constraint prevents duplicate memberships per year.
-- Task 4a, Task 4b(i), Task 4b(ii)

CREATE TABLE ClubMemberships (
    membership_id INT NOT NULL AUTO_INCREMENT,
    student_id    INT NOT NULL,
    club_id       INT NOT NULL,
    year_joined   YEAR NOT NULL,
    PRIMARY KEY (membership_id),
    UNIQUE (student_id, club_id, year_joined),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (club_id)    REFERENCES Clubs(club_id)
);


-- TABLE 17: Fees
-- Student fee billing and payment records per term.
-- DECIMAL(10,2) used for money values to ensure accuracy.
-- Task 4a, Task 4b(i), Task 4b(ii)

CREATE TABLE Fees (
    fee_id        INT NOT NULL AUTO_INCREMENT,
    student_id    INT NOT NULL,
    amount_billed DECIMAL(10,2) NOT NULL,
    amount_paid   DECIMAL(10,2) NOT NULL DEFAULT 0,
    term          INT NOT NULL,
    academic_year VARCHAR(10) NOT NULL,
    payment_date  DATE,
    PRIMARY KEY (fee_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);


-- TABLE 18: SupplementaryExams
-- Separate table for supplementary exam results as required
-- by the assessment. Students scoring below 60% must pay a
-- fee before sitting the supplementary exam.
-- Task 4a, Task 4b(i), Task 4b(ii)

CREATE TABLE SupplementaryExams (
    supp_id       INT NOT NULL AUTO_INCREMENT,
    student_id    INT NOT NULL,
    subject_id    INT NOT NULL,
    term          INT NOT NULL,
    academic_year VARCHAR(10) NOT NULL,
    supp_score    DECIMAL(4,1),
    fee_paid      TINYINT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (supp_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id)
);


-- TASK 4c: SCHEMA MODIFICATIONS

-- ------------------------------------------------------------
-- TASK 4c(i): Add a new column to an existing table
-- Adding nationality column to Students table.
-- DEFAULT 'Kenyan' applied since most students are Kenyan.
-- ------------------------------------------------------------
ALTER TABLE Students
ADD COLUMN nationality VARCHAR(50) DEFAULT 'Kenyan';

-- ------------------------------------------------------------
-- TASK 4c(ii): Modify the data type of a non-referenced column
-- Changing phone in Firms from VARCHAR(20) to VARCHAR(30).
-- phone is non-referenced (not used as a FOREIGN KEY anywhere)
-- making it safe to modify without breaking relationships.
-- ------------------------------------------------------------
ALTER TABLE Firms
MODIFY COLUMN phone VARCHAR(30);

-- ------------------------------------------------------------
-- TASK 4c(iii): Export, Drop, and Recreate a table
-- The Firms table was exported via phpMyAdmin Export button,
-- then dropped, then recreated with the same structure.
-- Attachments was dropped first (child table) before Firms.
-- Both tables were then recreated in correct order:
-- Firms first (parent), then Attachments (child).
-- ------------------------------------------------------------
DROP TABLE Attachments;
DROP TABLE Firms;

CREATE TABLE Firms (
    firm_id        INT NOT NULL AUTO_INCREMENT,
    firm_name      VARCHAR(150) NOT NULL,
    location       VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    phone          VARCHAR(30),
    email          VARCHAR(100),
    PRIMARY KEY (firm_id)
);

CREATE TABLE Attachments (
    attachment_id   INT NOT NULL AUTO_INCREMENT,
    student_id      INT NOT NULL,
    firm_id         INT NOT NULL,
    start_date      DATE NOT NULL,
    end_date        DATE,
    attachment_type VARCHAR(20) NOT NULL,
    status          VARCHAR(20) NOT NULL DEFAULT 'ongoing',
    PRIMARY KEY (attachment_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (firm_id)    REFERENCES Firms(firm_id)
);


-- VERIFICATION: Confirming all 18 tables exist

SHOW TABLES;
