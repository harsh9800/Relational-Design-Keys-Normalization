1-> Students
Why separate table: Stores core student information and serves as the central entity for all operations involving learners

Primary Key: student_id (unique identifier, follows format S0001)

Foreign Keys: None (this is a base table)

Composite Key: Not required

Unique Columns: student_id, roll_number (each student must have unique ID and roll number)

NOT NULL: student_id, roll_number, full_name, email, batch_id, admission_date (all essential data)

2-> Batches
Why separate table: Groups students by their learning cohorts/departments and manages batch-specific information

Primary Key: batch_id (unique identifier, follows format B001)

Foreign Keys: None (base table)

Composite Key: Not required

Unique Columns: batch_id

NOT NULL: batch_id, batch_name, start_date

3-> Courses
Why separate table: Manages course catalog, curriculum, and course-specific details

Primary Key: course_id (unique identifier)

Foreign Keys: None (base table)

Composite Key: Not required

Unique Columns: course_id, course_code

NOT NULL: course_id, course_name, instructor_id

4-> Enrollments
Why separate table: Links students to courses they're registered for, tracks enrollment status and dates

Primary Key: Composite key of (student_id, course_id) - a student can enroll in multiple courses

Foreign Keys: student_id (references Students), course_id (references Courses), batch_id (references Batches)

Composite Key: Required - (student_id, course_id)

Unique Columns: enrollment_id (if used), or (student_id, course_id, batch_id)

NOT NULL: student_id, course_id, enrollment_date, status

5-> Problems
Why separate table: Stores coding problems, their difficulty levels, and metadata

Primary Key: problem_id (unique identifier)

Foreign Keys: None (base table)

Composite Key: Not required

Unique Columns: problem_id, problem_code

NOT NULL: problem_id, problem_text, difficulty_level

6-> Contests
Why separate table: Manages coding competitions and hackathons

Primary Key: contest_id (unique identifier)

Foreign Keys: None (base table)

Composite Key: Not required

Unique Columns: contest_id, contest_name

NOT NULL: contest_id, contest_name, start_time, end_time

7-> Submissions
Why separate table: Tracks all code submissions by students for problems and contests

Primary Key: Composite key of (submission_id) or (student_id, problem_id, timestamp)

Foreign Keys: student_id (Students), problem_id (Problems), contest_id (Contests - optional)

Composite Key: submission_id (if using auto-increment) or (student_id, problem_id, timestamp)

Unique Columns: submission_id

NOT NULL: submission_id, student_id, problem_id, submission_timestamp, status

8-> Test Results
Why separate table: Stores evaluation results for submissions (scores, feedback, etc.)

Primary Key: test_result_id (unique identifier)

Foreign Keys: submission_id (Submissions), test_case_id (Test Cases)

Composite Key: Not required

Unique Columns: test_result_id

NOT NULL: test_result_id, submission_id, score, test_date

9-> Sessions
Why separate table: Tracks user login sessions and activity for security and analytics

Primary Key: session_id (unique identifier)

Foreign Keys: student_id (Students)

Composite Key: Not required

Unique Columns: session_id

NOT NULL: session_id, student_id, login_time, logout_time

10-> Attendance
Why separate table: Monitors student participation in classes, labs, and events

Primary Key: Composite key of (student_id, session_date, session_type)

Foreign Keys: student_id (Students), session_id (Sessions - optional)

Composite Key: Required - (student_id, session_date)

Unique Columns: attendance_id (if used)

NOT NULL: student_id, session_date, attendance_status

Task 3

Students Table
Primary Key: student_id
Justification: student_id (S0001, S0002, etc.) is the best primary key because:

It's guaranteed to be unique and non-null
It's system-generated, preventing business logic conflicts
It's immutable (won't change during student's academic career)
It's minimal (single column) and efficient for indexing
Candidate Keys: student_id, roll_number
Justification: Both columns uniquely identify students:

student_id: System-assigned unique identifier
roll_number: Unique roll numbers (CJ250001, CJ250002, etc.)
Both could serve as primary keys, but student_id is preferred
Alternate Keys: roll_number
Justification: Since student_id is the primary key, roll_number becomes an alternate key - it's unique but not the chosen primary key.

Composite Keys: None in students table
Justification: No combination of columns is needed for uniqueness since individual columns suffice.

Foreign Keys: None (base table)
Justification: Students table is referenced by other tables, not referencing others.

NOT NULL Constraints:
student_id: Essential for entity identity
roll_number: Required for student identification
full_name: Required for addressing students
email: Required for communication
batch_id: Required for batch assignment
admission_date: Required for tracking
enrollment_status: Required for academic status
UNIQUE Constraints:
student_id: Primary key automatically unique
roll_number: Must be unique across all students
email: Must be unique (one email per student)
CHECK Constraints:
enrollment_status: CHECK (enrollment_status IN ('active', 'inactive', 'dropped', 'graduated'))
graduation_year: CHECK (graduation_year >= 2025 AND graduation_year <= 2030)
admission_date: CHECK (admission_date <= CURRENT_DATE)
student_id: CHECK (student_id LIKE 'S[0-9][0-9][0-9][0-9]')
Batches Table
Primary Key: batch_id
Justification: Unique batch identifier (B001, B002, etc.)

Candidate Keys: batch_id, batch_name
Justification: Both uniquely identify batches

Alternate Keys: batch_name
NOT NULL Constraints: batch_id, batch_name, start_date
UNIQUE Constraints: batch_id, batch_name
CHECK Constraints:
start_date: CHECK (start_date <= CURRENT_DATE)
duration_months: CHECK (duration_months > 0 AND duration_months <= 24)
Courses Table
Primary Key: course_id
Justification: Unique course identifier

Candidate Keys: course_id, course_code
Justification: Both uniquely identify courses

Alternate Keys: course_code
NOT NULL Constraints: course_id, course_name, instructor_id
UNIQUE Constraints: course_id, course_code
CHECK Constraints:
credits: CHECK (credits > 0 AND credits <= 6)
level: CHECK (level IN ('beginner', 'intermediate', 'advanced'))
Enrollments Table (Junction Table)
Primary Key: Composite key (student_id, course_id)
Justification: A student can enroll in multiple courses, and a course can have multiple students - this composite key ensures one enrollment per student-course combination.

Candidate Keys: Composite key (student_id, course_id)
Alternate Keys: None (composite key is the only choice)
Composite Keys: (student_id, course_id)
Justification: Required to uniquely identify enrollments - a student can only enroll once in a specific course.

Foreign Keys:
student_id → Students(student_id)
course_id → Courses(course_id)
batch_id → Batches(batch_id)
NOT NULL Constraints: student_id, course_id, enrollment_date, status
UNIQUE Constraints: enrollment_id (if present) or the composite key itself
CHECK Constraints:
status: CHECK (status IN ('enrolled', 'active', 'completed', 'dropped'))
enrollment_date: CHECK (enrollment_date <= CURRENT_DATE)
completion_date: CHECK (completion_date >= enrollment_date)
Problems Table
Primary Key: problem_id
Justification: Unique problem identifier

Candidate Keys: problem_id, problem_code
Justification: Both uniquely identify problems

Alternate Keys: problem_code
NOT NULL Constraints: problem_id, problem_text, difficulty_level
UNIQUE Constraints: problem_id, problem_code
CHECK Constraints:
difficulty_level: CHECK (difficulty_level IN ('easy', 'medium', 'hard'))
points: CHECK (points > 0 AND points <= 100)
time_limit: CHECK (time_limit > 0 AND time_limit <= 300)
Submissions Table
Primary Key: submission_id
Justification: Each submission needs a unique identifier

Candidate Keys: submission_id, composite key (student_id, problem_id, timestamp)
Justification: Both could uniquely identify submissions

Alternate Keys: None (if submission_id is primary)
Composite Keys: (student_id, problem_id, submission_timestamp)
Justification: Ensures a student can't submit multiple times for the same problem at the same exact time, and tracks submission history.

Foreign Keys:
student_id → Students(student_id)
problem_id → Problems(problem_id)
contest_id → Contests(contest_id) (nullable)
NOT NULL Constraints: submission_id, student_id, problem_id, submission_timestamp, status
UNIQUE Constraints: submission_id, composite key (student_id, problem_id, submission_timestamp)
CHECK Constraints:
status: CHECK (status IN ('submitted', 'compiling', 'running', 'completed', 'failed'))
submission_timestamp: CHECK (submission_timestamp <= CURRENT_TIMESTAMP)
score: CHECK (score >= 0 AND score <= 100)