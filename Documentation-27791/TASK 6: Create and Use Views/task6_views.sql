-- TASK 6: CREATE AND USE VIEWS

-- TASK 6a: CREATE VIEWS FOR DIFFERENT ROLES

-- VIEW 1: Registrar View
-- Shows student personal details, enrollment status,
-- class and course information.
-- Used by: Registrar for student registration and management

CREATE VIEW view_registrar AS
SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.date_of_birth,
    s.gender,
    s.phone,
    s.email,
    s.enrollment_status,
    s.nationality,
    c.class_name,
    co.course_name,
    co.course_type
FROM Students s
JOIN Classes c  ON s.class_id  = c.class_id
JOIN Courses co ON c.course_id = co.course_id;

-- VIEW 2: HOD (Head of Department) View
-- Shows lecturer workload assignments per department.
-- Includes specialty and extra role flag to support
-- workload allocation decisions.
-- Used by: Heads of Department for workload planning

CREATE VIEW view_hod AS
SELECT 
    d.name                                 AS department,
    CONCAT(l.first_name, ' ', l.last_name) AS lecturer,
    l.specialty,
    l.has_extra_role,
    sub.subject_name,
    c.class_name,
    wa.term,
    wa.academic_year,
    wa.hours_allocated
FROM WorkloadAllocations wa
JOIN Lecturers   l   ON wa.lecturer_id  = l.lecturer_id
JOIN Subjects    sub ON wa.subject_id   = sub.subject_id
JOIN Classes     c   ON wa.class_id     = c.class_id
JOIN Departments d   ON l.department_id = d.department_id;


-- VIEW 3: Lecturer View
-- Shows each lecturer's teaching schedule including
-- subjects, classes, terms and hours allocated.
-- Used by: Lecturers to see their own teaching assignments

CREATE VIEW view_lecturer AS
SELECT 
    CONCAT(l.first_name, ' ', l.last_name) AS lecturer_name,
    l.specialty,
    l.has_extra_role,
    sub.subject_name,
    sub.hours_per_week,
    c.class_name,
    wa.term,
    wa.academic_year,
    wa.hours_allocated
FROM WorkloadAllocations wa
JOIN Lecturers l   ON wa.lecturer_id = l.lecturer_id
JOIN Subjects  sub ON wa.subject_id  = sub.subject_id
JOIN Classes   c   ON wa.class_id    = c.class_id;


-- VIEW 4: Dean View
-- Institution-wide overview of all departments, courses,
-- classes and enrolled student counts.
-- Used by: Dean for institutional planning and oversight

CREATE VIEW view_dean AS
SELECT 
    d.name AS department,
    co.course_name,
    co.course_type,
    c.class_name,
    c.intake_year,
    c.intake_month,
    COUNT(s.student_id) AS enrolled_students
FROM Courses co
JOIN Departments d  ON co.department_id = d.department_id
JOIN Classes     c  ON co.course_id     = c.course_id
LEFT JOIN Students s ON c.class_id      = s.class_id
GROUP BY d.name, co.course_name, co.course_type,
         c.class_name, c.intake_year, c.intake_month;


-- VIEW 5: Exam Performance View (original version)
-- Shows assessment scores and totals per student per subject.
-- supplementary exam results.
-- Used by: Exam office, lecturers, registrar

CREATE VIEW view_exam_performance AS
SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    sub.subject_name,
    a.term,
    a.academic_year,
    a.cat1_score,
    a.cat2_score,
    a.exam_score,
    (a.cat1_score + a.cat2_score + a.exam_score) AS total_marks,
    a.attendance_pct
FROM Assessments a
JOIN Students s   ON a.student_id = s.student_id
JOIN Subjects sub ON a.subject_id = sub.subject_id;


-- VIEW 6: Accounts View
-- Shows fee billing, payments and outstanding balances
-- per student per term.
-- balance = amount_billed - amount_paid (calculated in view)
-- Used by: Accounts office for fee management and reporting

CREATE VIEW view_accounts AS
SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    d.name AS department,
    co.course_name,
    f.term,
    f.academic_year,
    f.amount_billed,
    f.amount_paid,
    (f.amount_billed - f.amount_paid) AS balance,
    f.payment_date
FROM Fees f
JOIN Students    s  ON f.student_id     = s.student_id
JOIN Classes     cl ON s.class_id       = cl.class_id
JOIN Courses     co ON cl.course_id     = co.course_id
JOIN Departments d  ON co.department_id = d.department_id;

-- VIEW 7: Workload View
-- Summarizes total teaching hours per lecturer per term.
-- Includes has_extra_role to verify reduced hours for
-- lecturers with additional responsibilities.
-- Used by: HODs and administration for workload monitoring

CREATE VIEW view_workload AS
SELECT
    l.lecturer_id,
    l.first_name,
    l.last_name,
    l.specialty,
    l.has_extra_role,
    d.name AS department,
    wa.term,
    wa.academic_year,
    COUNT(wa.subject_id)    AS subjects_count,
    SUM(wa.hours_allocated) AS total_hours
FROM WorkloadAllocations wa
JOIN Lecturers   l ON wa.lecturer_id  = l.lecturer_id
JOIN Departments d ON l.department_id = d.department_id
GROUP BY l.lecturer_id, l.first_name, l.last_name,
         l.specialty, l.has_extra_role, d.name,
         wa.term, wa.academic_year;

-- Verify all 7 views were created successfully
SHOW FULL TABLES WHERE Table_type = 'VIEW';


-- TASK 6b: RETRIEVE DATA FROM VIEWS



-- 6b(i): Students due for next graduation
-- Graduation held every two years.
-- Students with completed status are eligible.

SELECT 
    student_name,
    course_name,
    course_type,
    enrollment_status
FROM view_registrar
WHERE enrollment_status = 'completed';

-- 6b(ii): Students with fee balances above 10,000
-- per department
-- Used by accounts office for fee follow-up

SELECT 
    department,
    student_name,
    course_name,
    term,
    academic_year,
    amount_billed,
    amount_paid,
    balance
FROM view_accounts
WHERE balance > 10000
ORDER BY department, balance DESC;


-- 6b(iii): Exam performance per student per subject
-- Pass = total marks >= 60 out of 100

SELECT 
    student_name,
    subject_name,
    term,
    academic_year,
    total_marks,
    CASE
        WHEN total_marks >= 60 THEN 'Pass'
        ELSE 'Fail'
    END AS result
FROM view_exam_performance
WHERE term = 1
AND academic_year = '2024/2025'
ORDER BY total_marks DESC;


-- 6b(iv): Students in more than one club

SELECT 
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(cm.club_id) AS club_count
FROM ClubMemberships cm
JOIN Students s ON cm.student_id = s.student_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(cm.club_id) > 1
ORDER BY club_count DESC;

-- 6b(v): Fees collected per department per term per year
-- Shows total billed, collected and outstanding per dept

SELECT 
    department,
    term,
    academic_year,
    SUM(amount_billed)  AS total_billed,
    SUM(amount_paid)    AS total_collected,
    SUM(balance)        AS total_outstanding
FROM view_accounts
GROUP BY department, term, academic_year
ORDER BY department, term;


-- 6b(vi): Students scheduled for supplementary exams
-- fee_paid=0: fee not paid
-- fee_paid=1, supp_score=NULL: paid, awaiting exam
-- fee_paid=1, supp_score NOT NULL: completed

SELECT 
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    sub.subject_name,
    se.term,
    se.academic_year,
    se.supp_score,
    se.fee_paid
FROM SupplementaryExams se
JOIN Students s   ON se.student_id = s.student_id
JOIN Subjects sub ON se.subject_id = sub.subject_id
WHERE se.term = 1
AND se.academic_year = '2024/2025'
ORDER BY se.fee_paid DESC;


-- 6b(vii): Students on attachment per department
-- in the current term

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


-- 6b(viii): Student transcript for Brian Otieno
-- Term 1, academic year 2024/2025
-- Shows all subjects, scores, totals and pass/fail result

SELECT 
    student_name,
    subject_name,
    term,
    academic_year,
    cat1_score,
    cat2_score,
    exam_score,
    total_marks,
    attendance_pct,
    CASE
        WHEN total_marks >= 60 THEN 'Pass'
        ELSE 'Fail'
    END AS result
FROM view_exam_performance
WHERE student_name = 'Brian Otieno'
AND term = 1
AND academic_year = '2024/2025';


-- TASK 6c: UPDATE, DROP AND RECREATE VIEW


-- ------------------------------------------------------------
-- 6c(i): Update view_exam_performance to include
-- supplementary exam results.

-- First check the original view definition
SHOW CREATE VIEW view_exam_performance;


-- 6c(ii): Drop the exam performance view

DROP VIEW view_exam_performance;


-- 6c(iii): Recreate view with supplementary exam results

CREATE VIEW view_exam_performance AS
SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    sub.subject_name,
    a.term,
    a.academic_year,
    a.cat1_score,
    a.cat2_score,
    a.exam_score,
    (a.cat1_score + a.cat2_score + a.exam_score) AS total_marks,
    a.attendance_pct,
    se.supp_score,
    se.fee_paid AS supp_fee_paid
FROM Assessments a
JOIN Students s   ON a.student_id    = s.student_id
JOIN Subjects sub ON a.subject_id    = sub.subject_id
LEFT JOIN SupplementaryExams se
    ON se.student_id    = a.student_id
    AND se.subject_id   = a.subject_id
    AND se.term         = a.term
    AND se.academic_year = a.academic_year;

-- Verify the updated view works correctly
SELECT * FROM view_exam_performance LIMIT 5;
