1-> The students table contains individual student information including their personal details and academic information such as:

student_id (Represent student)
roll_number (Student's roll no)
full_name (Complete name of student)
email (Student's email id)
batch_id (Student's batch he/she applied)
admisson_date (Date when students admitted)
enrollment_status (Status of student active, dropped, graduated)
graduation_year (Student's graduation year)

2-> batches table having batches data such as:

batch_id (Represent batch)
batch_code (Represent batch code)
program (Represent batch program)
start_date (Represent when batch starts)
end_date (Represent when batch ends)
batch_status (Represent if batch is active or completed)

3-> courses table contains information about academic courses offered by the institution, including their identification codes, titles, current status, and credit requirements.

course_id: unique identifier for each course record
course_code: Standardized course code used for course identification
course_title: Human-readable name of the course (e.g., "Programming Fundamentals")
course_status: Current status of the course (active, archived, draft)
credit_hours: Number of credits required to complete the course

4-> The enrollments table tracks student course registrations, serving as the central junction table that connects students with courses. It records when students enroll, their current status, and final outcomes

enrollment_id: unique identifier for each enrollment record
student_id: Foreign key linking to students table - identifies which student enrolled
course_id: Foreign key linking to courses table - identifies which course was enrolled in
enrolled_on: Date when student registered for the course (YYYY-MM-DD format)
enrollment_status: Current status of enrollment - "active" (ongoing), "completed" (finished), or "dropped" (withdrew)
final_grade: Letter grade received after course completion (A, B, C, D, F) - empty for active/dropped courses

5-> problems table contains all the coding/algorithmic problems available for students in the system, organized by course. Each problem has metadata including difficulty level, scoring, and availability status.

problem_id: Primary key - unique identifier for each problem (P0001-P0304)
course_id: Foreign key linking to courses table - identifies which course the problem belongs to
problem_code: Standardized code combining course code with problem number
title: Human-readable problem title
difficulty: Difficulty level categorization - "Easy", "Medium", "Hard", or "Very Hard"
max_score: Maximum points a student can earn by solving the problem
created_at: Date when the problem was created
is_active: Availability flag - 1 for active/available, 0 for inactive/disabled

6-> test_cases table represents test cases for a coding assessment platform that evaluates programming solutions against predefined inputs and expected outputs.

test_case_id: Unique identifier for each test case
problem_id: Groups test cases by programming problem
case_no: Sequential test case number within each problem
input_label: Label/identifier for test input
expected_output_label: Label/identifier for expected output
points: Scoring weight for each test case
is_hidden: Visibility flag - 0 = visible to users, 1 = hidden test cases

7-> contests table represents one scheduled programming contest/challenge. Contests are time-bound events where students solve programming problems within a specific timeframe, the system tracks contest lifecycle from scheduling through completion.

contest_id (CT001, CT002...): Unique primary key for each contest
course_id (C002, C003...): Foreign key linking to course offerings
contest_title: Human-readable contest name indicating course and week (e.g., "CS205 Weekly Challenge 1")
start_time: Contest start time.
end_time: Contest end time.
contest_status: Current state of the contest (published, completed, done, scheduled).

8-> contest_problem table is a contest management system where programming contests are organized with multiple problems, and each contest has problems ordered sequentially

contest_id: Identifies specific contests (CT001, CT002, etc.)
problem_id: Unique identifier for individual problems (P0059, P0062, etc.)
problem_order: Sequential position of the problem within each contest (1-5)

9-> submissions table Records every attempt by students to solve programming problems tracks performance metrics (score, runtime, status) maintains historical submission data with timestamps links students to specific problems in specific contests.

submission_id: Unique identifier for each submission (SUB000001, etc.)
student_id: Unique identifier for each student (S0282, etc.)
problem_id: Reference to the problem being attempted
contest_id: Reference to the contest where the problem was attempted
language: Programming language used (C++, Java, Python, JavaScript, Go, C)
submitted_at: Timestamp when submission was made
status: Result of the submission (Accepted, Wrong Answer, Runtime Error, etc.)
score: Points awarded for the submission
runtime_ms: Execution time in milliseconds

10-> test_results table records the detailed results of each test case execution for every submission tracks performance metrics at the granular test case level (runtime, memory) maintains the evaluation status of individual test cases
provides the foundation for calculating final submission scores

result_id: Unique identifier for each test case result
submission_id: Links to the specific submission being tested
test_case_id: Reference to the specific test case being executed
result_status: Outcome of this test case (Passed, Failed, Runtime Error, etc.)
runtime_ms: Execution time for this specific test case
memory_kb: Memory usage for this specific test case
awarded_points: Points awarded for this specific test case

11->The attendance table is a transactional table that records student attendance for specific sessions or classes. It functions as a fact table in what appears to be an educational management system, capturing attendance events for individual students during scheduled sessions.

attendance_id: Unique identifier for each attendance record
session_id: Identifies the specific session/class/meeting
student_id: Identifies individual students
attendance_status: present, absent,late
Purpose: Business logic field capturing attendance state
marked_at: Records when attendance was marked/recorded
