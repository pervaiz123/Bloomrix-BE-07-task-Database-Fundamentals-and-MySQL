# School Management System — ER Diagram

## Entity Relationship Diagram

```mermaid
erDiagram

    STUDENTS ||--o{ ENROLLMENTS : registers
    CLASSES ||--o{ ENROLLMENTS : contains
    COURSES ||--o{ CLASSES : offers
    TEACHERS ||--o{ CLASSES : teaches
    ENROLLMENTS ||--o{ STUDENT_ATTENDANCE : records

    STUDENTS {
        INT student_id PK
        VARCHAR admission_number UK
        VARCHAR first_name
        VARCHAR last_name
        DATE date_of_birth
        VARCHAR gender
        VARCHAR email UK
        VARCHAR phone
        TEXT address
        DATE admission_date
        VARCHAR status
        DATETIME created_at
    }

    TEACHERS {
        INT teacher_id PK
        VARCHAR employee_number UK
        VARCHAR first_name
        VARCHAR last_name
        VARCHAR email UK
        VARCHAR phone
        DATE hire_date
        VARCHAR specialization
        VARCHAR employment_status
        DATETIME created_at
    }

    COURSES {
        INT course_id PK
        VARCHAR course_code UK
        VARCHAR course_name
        TEXT description
        DECIMAL credits
        TINYINT is_active
        DATETIME created_at
    }

    CLASSES {
        INT class_id PK
        VARCHAR class_code UK
        INT course_id FK
        INT teacher_id FK
        CHAR academic_year
        VARCHAR term
        VARCHAR section
        VARCHAR room
        SMALLINT capacity
        DATE start_date
        DATE end_date
        VARCHAR status
        DATETIME created_at
    }

    ENROLLMENTS {
        INT enrollment_id PK
        INT student_id FK
        INT class_id FK
        DATE enrollment_date
        VARCHAR enrollment_status
        DECIMAL final_grade
        DATETIME created_at
    }

    STUDENT_ATTENDANCE {
        INT attendance_id PK
        INT enrollment_id FK
        DATE attendance_date
        VARCHAR attendance_status
        TEXT remarks
        DATETIME recorded_at
    }
```
