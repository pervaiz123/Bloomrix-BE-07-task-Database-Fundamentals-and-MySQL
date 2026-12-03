USE school_management;
-- --------------------------------------------------
-- 1. Sample Students
-- --------------------------------------------------
INSERT IGNORE INTO students (
        student_id,
        admission_number,
        first_name,
        last_name,
        date_of_birth,
        gender,
        email,
        phone,
        address,
        admission_date,
        status
    )
VALUES (
        1,
        'ADM-2026-001',
        'Ayesha',
        'Noor',
        '2010-04-12',
        'female',
        'ayesha.noor@student.test',
        '03001234501',
        'Karachi, Pakistan',
        '2026-01-10',
        'active'
    ),
    (
        2,
        'ADM-2026-002',
        'Bilal',
        'Ahmed',
        '2009-08-21',
        'male',
        'bilal.ahmed@student.test',
        '03001234502',
        'Hyderabad, Pakistan',
        '2026-01-12',
        'active'
    ),
    (
        3,
        'ADM-2026-003',
        'Hira',
        'Malik',
        '2010-02-15',
        'female',
        'hira.malik@student.test',
        '03001234503',
        'Karachi, Pakistan',
        '2026-01-15',
        'active'
    ),
    (
        4,
        'ADM-2026-004',
        'Hamza',
        'Ali',
        '2009-11-05',
        'male',
        'hamza.ali@student.test',
        '03001234504',
        'Sukkur, Pakistan',
        '2026-01-18',
        'active'
    ),
    (
        5,
        'ADM-2026-005',
        'Sara',
        'Khan',
        '2010-06-30',
        'female',
        'sara.khan@student.test',
        '03001234505',
        'Karachi, Pakistan',
        '2026-01-20',
        'active'
    ),
    (
        6,
        'ADM-2026-006',
        'Usman',
        'Raza',
        '2009-09-17',
        'male',
        'usman.raza@student.test',
        '03001234506',
        'Larkana, Pakistan',
        '2026-01-22',
        'active'
    );
-- --------------------------------------------------
-- 2. Sample Teachers
-- --------------------------------------------------
INSERT IGNORE INTO teachers (
        teacher_id,
        employee_number,
        first_name,
        last_name,
        email,
        phone,
        hire_date,
        specialization,
        employment_status
    )
VALUES (
        1,
        'EMP-2026-001',
        'Ahmed',
        'Khan',
        'ahmed.khan@school.test',
        '03111234501',
        '2022-03-01',
        'Mathematics and Computer Science',
        'active'
    ),
    (
        2,
        'EMP-2026-002',
        'Fatima',
        'Siddiqui',
        'fatima.siddiqui@school.test',
        '03111234502',
        '2021-08-15',
        'English Language',
        'active'
    ),
    (
        3,
        'EMP-2026-003',
        'Salman',
        'Raza',
        'salman.raza@school.test',
        '03111234503',
        '2023-01-10',
        'General Science',
        'active'
    );
-- --------------------------------------------------
-- 3. Sample Courses
-- --------------------------------------------------
INSERT IGNORE INTO courses (
        course_id,
        course_code,
        course_name,
        description,
        credits,
        is_active
    )
VALUES (
        1,
        'MTH-101',
        'Mathematics',
        'Fundamental mathematical concepts and problem solving.',
        3.0,
        1
    ),
    (
        2,
        'ENG-101',
        'English Language',
        'English grammar, reading, writing, and communication.',
        3.0,
        1
    ),
    (
        3,
        'SCI-101',
        'General Science',
        'Introduction to scientific concepts and practical learning.',
        4.0,
        1
    ),
    (
        4,
        'ICT-101',
        'Computer Studies',
        'Computer fundamentals and digital literacy.',
        3.0,
        1
    );
-- --------------------------------------------------
-- 4. Sample Classes
-- --------------------------------------------------
INSERT IGNORE INTO classes (
        class_id,
        class_code,
        course_id,
        teacher_id,
        academic_year,
        term,
        section,
        room,
        capacity,
        start_date,
        end_date,
        status
    )
VALUES (
        1,
        'CLS-MTH-2026-A',
        1,
        1,
        '2026-2027',
        'Semester 1',
        'A',
        'Room A-101',
        30,
        '2026-08-10',
        '2026-12-20',
        'active'
    ),
    (
        2,
        'CLS-ENG-2026-A',
        2,
        2,
        '2026-2027',
        'Semester 1',
        'A',
        'Room A-102',
        30,
        '2026-08-10',
        '2026-12-20',
        'active'
    ),
    (
        3,
        'CLS-SCI-2026-A',
        3,
        3,
        '2026-2027',
        'Semester 1',
        'A',
        'Room B-101',
        25,
        '2026-08-10',
        '2026-12-20',
        'active'
    ),
    (
        4,
        'CLS-ICT-2026-A',
        4,
        1,
        '2026-2027',
        'Semester 1',
        'A',
        'Computer Lab 1',
        25,
        '2026-08-10',
        '2026-12-20',
        'active'
    );
-- --------------------------------------------------
-- 5. Sample Enrollments
-- --------------------------------------------------
INSERT IGNORE INTO enrollments (
        enrollment_id,
        student_id,
        class_id,
        enrollment_date,
        enrollment_status,
        final_grade
    )
VALUES (1, 1, 1, '2026-08-10', 'enrolled', NULL),
    (2, 1, 2, '2026-08-10', 'enrolled', NULL),
    (3, 2, 1, '2026-08-10', 'enrolled', NULL),
    (4, 2, 3, '2026-08-10', 'enrolled', NULL),
    (5, 3, 2, '2026-08-10', 'enrolled', NULL),
    (6, 3, 3, '2026-08-10', 'enrolled', NULL),
    (7, 4, 1, '2026-08-10', 'enrolled', NULL),
    (8, 4, 4, '2026-08-10', 'enrolled', NULL),
    (9, 5, 2, '2026-08-10', 'enrolled', NULL),
    (10, 5, 4, '2026-08-10', 'enrolled', NULL),
    (11, 6, 3, '2026-08-10', 'enrolled', NULL),
    (12, 6, 4, '2026-08-10', 'enrolled', NULL);
-- --------------------------------------------------
-- 6. Sample Student Attendance
-- --------------------------------------------------
INSERT IGNORE INTO student_attendance (
        attendance_id,
        enrollment_id,
        attendance_date,
        attendance_status,
        remarks
    )
VALUES (1, 1, '2026-08-11', 'present', NULL),
    (2, 1, '2026-08-12', 'present', NULL),
    (3, 2, '2026-08-11', 'present', NULL),
    (
        4,
        3,
        '2026-08-11',
        'late',
        'Arrived after the scheduled start.'
    ),
    (5, 4, '2026-08-11', 'present', NULL),
    (6, 5, '2026-08-11', 'absent', NULL),
    (7, 6, '2026-08-11', 'present', NULL),
    (8, 7, '2026-08-11', 'present', NULL),
    (
        9,
        8,
        '2026-08-11',
        'excused',
        'Absence approved by the school.'
    ),
    (10, 9, '2026-08-11', 'present', NULL),
    (11, 10, '2026-08-11', 'present', NULL),
    (12, 11, '2026-08-11', 'late', NULL),
    (13, 12, '2026-08-11', 'present', NULL);