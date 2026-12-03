-- Create the School Management database.
CREATE DATABASE IF NOT EXISTS school_management
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE school_management;

-- --------------------------------------------------
-- 1. Students
-- --------------------------------------------------

CREATE TABLE IF NOT EXISTS students (
    student_id INT UNSIGNED AUTO_INCREMENT,
    admission_number VARCHAR(30) NOT NULL,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    date_of_birth DATE NULL,
    gender VARCHAR(20) NULL,
    email VARCHAR(254) NULL,
    phone VARCHAR(25) NULL,
    address TEXT NULL,
    admission_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (student_id),

    CONSTRAINT uq_students_admission_number
        UNIQUE (admission_number),

    CONSTRAINT uq_students_email
        UNIQUE (email),

    CONSTRAINT chk_students_gender
        CHECK (
            gender IS NULL
            OR gender IN (
                'male',
                'female',
                'other',
                'prefer_not_to_say'
            )
        ),

    CONSTRAINT chk_students_status
        CHECK (status IN ('active', 'inactive', 'graduated', 'suspended')),

    INDEX idx_students_name (last_name, first_name)

) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;


-- --------------------------------------------------
-- 2. Teachers
-- --------------------------------------------------

CREATE TABLE IF NOT EXISTS teachers (
    teacher_id INT UNSIGNED AUTO_INCREMENT,
    employee_number VARCHAR(30) NOT NULL,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    email VARCHAR(254) NOT NULL,
    phone VARCHAR(25) NULL,
    hire_date DATE NOT NULL,
    specialization VARCHAR(100) NULL,
    employment_status VARCHAR(20) NOT NULL DEFAULT 'active',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (teacher_id),

    CONSTRAINT uq_teachers_employee_number
        UNIQUE (employee_number),

    CONSTRAINT uq_teachers_email
        UNIQUE (email),

    CONSTRAINT chk_teachers_status
        CHECK (
            employment_status IN (
                'active',
                'inactive',
                'on_leave'
            )
        ),

    INDEX idx_teachers_name (last_name, first_name)

) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;


-- --------------------------------------------------
-- 3. Courses
-- --------------------------------------------------

CREATE TABLE IF NOT EXISTS courses (
    course_id INT UNSIGNED AUTO_INCREMENT,
    course_code VARCHAR(20) NOT NULL,
    course_name VARCHAR(120) NOT NULL,
    description TEXT NULL,
    credits DECIMAL(4,1) NOT NULL DEFAULT 3.0,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (course_id),

    CONSTRAINT uq_courses_course_code
        UNIQUE (course_code),

    CONSTRAINT chk_courses_credits
        CHECK (credits > 0 AND credits <= 30),

    CONSTRAINT chk_courses_is_active
        CHECK (is_active IN (0, 1)),

    INDEX idx_courses_name (course_name)

) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;


-- --------------------------------------------------
-- 4. Classes
-- --------------------------------------------------

CREATE TABLE IF NOT EXISTS classes (
    class_id INT UNSIGNED AUTO_INCREMENT,
    class_code VARCHAR(30) NOT NULL,
    course_id INT UNSIGNED NOT NULL,
    teacher_id INT UNSIGNED NOT NULL,
    academic_year CHAR(9) NOT NULL,
    term VARCHAR(30) NOT NULL DEFAULT 'Annual',
    section VARCHAR(20) NOT NULL DEFAULT 'A',
    room VARCHAR(30) NULL,
    capacity SMALLINT UNSIGNED NOT NULL DEFAULT 30,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'scheduled',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (class_id),

    CONSTRAINT uq_classes_class_code
        UNIQUE (class_code),

    CONSTRAINT uq_classes_course_offering
        UNIQUE (course_id, academic_year, term, section),

    CONSTRAINT chk_classes_capacity
        CHECK (capacity BETWEEN 1 AND 500),

    CONSTRAINT chk_classes_dates
        CHECK (end_date >= start_date),

    CONSTRAINT chk_classes_status
        CHECK (
            status IN (
                'scheduled',
                'active',
                'completed',
                'cancelled'
            )
        ),

    INDEX idx_classes_teacher_id (teacher_id),

    INDEX idx_classes_academic_year (academic_year),

    CONSTRAINT fk_classes_course
        FOREIGN KEY (course_id)
        REFERENCES courses (course_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_classes_teacher
        FOREIGN KEY (teacher_id)
        REFERENCES teachers (teacher_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT

) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;


-- --------------------------------------------------
-- 5. Enrollments
-- --------------------------------------------------

CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT UNSIGNED AUTO_INCREMENT,
    student_id INT UNSIGNED NOT NULL,
    class_id INT UNSIGNED NOT NULL,
    enrollment_date DATE NOT NULL,
    enrollment_status VARCHAR(20) NOT NULL DEFAULT 'enrolled',
    final_grade DECIMAL(5,2) NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (enrollment_id),

    CONSTRAINT uq_enrollments_student_class
        UNIQUE (student_id, class_id),

    CONSTRAINT chk_enrollments_status
        CHECK (
            enrollment_status IN (
                'enrolled',
                'completed',
                'withdrawn'
            )
        ),

    CONSTRAINT chk_enrollments_grade
        CHECK (
            final_grade IS NULL
            OR final_grade BETWEEN 0 AND 100
        ),

    INDEX idx_enrollments_class_id (class_id),

    INDEX idx_enrollments_status (enrollment_status),

    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id)
        REFERENCES students (student_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_enrollments_class
        FOREIGN KEY (class_id)
        REFERENCES classes (class_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT

) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;


-- --------------------------------------------------
-- 6. Student Attendance
-- --------------------------------------------------

CREATE TABLE IF NOT EXISTS student_attendance (
    attendance_id INT UNSIGNED AUTO_INCREMENT,
    enrollment_id INT UNSIGNED NOT NULL,
    attendance_date DATE NOT NULL,
    attendance_status VARCHAR(20) NOT NULL DEFAULT 'present',
    remarks TEXT NULL,
    recorded_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (attendance_id),

    CONSTRAINT uq_attendance_enrollment_date
        UNIQUE (enrollment_id, attendance_date),

    CONSTRAINT chk_attendance_status
        CHECK (
            attendance_status IN (
                'present',
                'absent',
                'late',
                'excused'
            )
        ),

    INDEX idx_attendance_date (attendance_date),

    INDEX idx_attendance_date_status (
        attendance_date,
        attendance_status
    ),

    CONSTRAINT fk_attendance_enrollment
        FOREIGN KEY (enrollment_id)
        REFERENCES enrollments (enrollment_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE

) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;