# 4. `README.md`

**Path:** `D:\BloomRix\Assignments\MySQL\BE07\README.md`

````markdown
# School Management System — MySQL Database

A normalized relational database designed to manage students, teachers, courses, classes, enrollments, and student attendance.

## Database

- Database name: `school_management`
- Database engine: InnoDB
- Character set: utf8mb4
- Collation: utf8mb4_unicode_ci
- Recommended version: MySQL 8.0.16 or later

## Database Tables

| Table              | Purpose                                      |
| ------------------ | -------------------------------------------- |
| students           | Stores student records                       |
| teachers           | Stores teacher records                       |
| courses            | Stores course information                    |
| classes            | Stores course offerings assigned to teachers |
| enrollments        | Connects students with their classes         |
| student_attendance | Stores attendance records for enrollments    |

## Relationships

### One-to-Many Relationships

1. Students to Enrollments: one student can have multiple enrollments.
2. Courses to Classes: one course can be offered in multiple classes.
3. Teachers to Classes: one teacher can teach multiple classes.
4. Classes to Enrollments: one class can contain multiple students.
5. Enrollments to Student Attendance: one enrollment can have multiple attendance records.

### Many-to-Many Relationship

Students and classes have a many-to-many relationship.

- A student can enroll in multiple classes.
- A class can have multiple students.
- The `enrollments` table connects both entities.
- A unique constraint on `student_id` and `class_id` prevents duplicate enrollments.

## Database Design and Normalization

### First Normal Form (1NF)

Each column contains a single value. Repeating groups and lists of values are not stored in individual columns.

### Second Normal Form (2NF)

Every non-key attribute depends on the complete candidate key.

In `enrollments`, enrollment-specific information depends on the combination of student and class. Student and class details are stored in their own tables.

### Third Normal Form (3NF)

Non-key attributes depend on their table's key rather than on other non-key attributes.

Teacher information is stored in `teachers`, course information in `courses`, and class offerings in `classes`. This avoids unnecessary duplication.

## Primary Keys

Each table has its own primary key:

- `students.student_id`
- `teachers.teacher_id`
- `courses.course_id`
- `classes.class_id`
- `enrollments.enrollment_id`
- `student_attendance.attendance_id`

## Foreign Keys

- `classes.course_id` references `courses.course_id`.
- `classes.teacher_id` references `teachers.teacher_id`.
- `enrollments.student_id` references `students.student_id`.
- `enrollments.class_id` references `classes.class_id`.
- `student_attendance.enrollment_id` references `enrollments.enrollment_id`.

Foreign keys maintain referential integrity.

Class, course, teacher, student, and enrollment records cannot be deleted while dependent records still reference them. Attendance records are deleted when their associated enrollment is deleted.

## Unique Constraints

- Student admission numbers and email addresses.
- Teacher employee numbers and email addresses.
- Course codes.
- Class codes.
- Course, academic year, term, and section combination.
- Student and class combination in enrollments.
- Enrollment and attendance date combination.

Unique email columns allow NULL values for students because an email address is optional. Teacher email addresses are required.

## Data Types

| Data type  | Usage                                                 |
| ---------- | ----------------------------------------------------- |
| INT        | Primary and foreign keys                              |
| VARCHAR    | Names, codes, email addresses, and statuses           |
| TEXT       | Addresses, descriptions, and remarks                  |
| DATE       | Birth, admission, hiring, class, and attendance dates |
| DATETIME   | Record creation and attendance timestamps             |
| DECIMAL    | Course credits and student grades                     |
| TINYINT(1) | Course activation status                              |
| SMALLINT   | Class capacity                                        |

## NULL and Default Values

Optional information such as student date of birth, gender, phone, address, and course descriptions can be NULL.

Default values are defined for student and teacher statuses, course credits, course activation, class terms, sections, capacity, class status, enrollment status, attendance status, and record timestamps.

## Indexes

Indexes support common searches and relationships:

- Student names.
- Teacher names.
- Course names.
- Class teachers and academic years.
- Enrollment class and status.
- Attendance dates and attendance statuses.

Primary and unique keys also provide indexes.

## Project Structure

```text
BE07/
├── database/
│   ├── schema.sql
│   └── seed.sql
├── docs/
│   └── er_diagram.md
├── README.md
└── .gitignore
```
````
