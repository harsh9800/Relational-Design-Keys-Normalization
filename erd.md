erDiagram
 STUDENTS {
 string student_id PK
 string roll_number UK
 string full_name
 string email UK
 string batch_id FK
 date admission_date
 varchar enrollment_status
 int graduation_year
 string enrollment_date
 date completion_date
 varchar status
 decimal grade
 decimal final_score
 }
 
 BATCHES {
 string batch_id PK
 string batch_name UK
 string instructor_id FK
 date start_date
 int duration_months
 int max_students
 boolean is_active
 }
 
 COURSES {
 string course_id PK
 string course_code UK
 string course_name
 string instructor_id FK
 int credits
 varchar level
 text description
 boolean is_active
 }
 
 INSTRUCTORS {
 string instructor_id PK
 string instructor_name
 string email UK
 string phone
 varchar specialization
 date hire_date
 boolean is_active
 }
 
 PROBLEMS {
 string problem_id PK
 string problem_code UK
 text problem_text
 int points
 int time_limit
 varchar difficulty_level
 varchar category
 text[] tags
 boolean is_active
 }
 
 CONTESTS {
 string contest_id PK
 string contest_name UK
 text description
 timestamp start_time
 timestamp end_time
 string instructor_id FK
 int max_participants
 boolean is_active
 }
 
 SUBMISSIONS {
 string submission_id PK
 string student_id FK
 string problem_id FK
 string contest_id FK
 timestamp submission_timestamp
 varchar status
 varchar language
 text code_content
 decimal score
 int execution_time_ms
 int memory_usage_kb
 int test_cases_passed
 int total_test_cases
 text feedback
 }
 
 TEST_RESULTS {
 string test_result_id PK
 string submission_id FK
 string test_case_id
 text test_input
 text expected_output
 text actual_output
 int test_points
 varchar test_status
 int execution_time_ms
 text error_message
 }
 
 STUDENT_ACTIVITY_LOG {
 string log_id PK
 string student_id FK
 varchar activity_type
 text activity_details
 inet ip_address
 text user_agent
 timestamp timestamp
 }
 
 ENROLLMENTS {
 string enrollment_id PK
 string student_id FK
 string course_id FK
 date enrollment_date
 date completion_date
 varchar status
 decimal grade
 decimal final_score
 }
 
 CONTEST_PROBLEMS {
 string contest_id FK
 string problem_id FK
 int points
 int penalty_time
 int order_number
 }
 
 STUDENTS }o--|| BATCHES : "belongs to"
 STUDENTS }o--|| SUBMISSIONS : "makes"
 STUDENTS }o--|| STUDENT_ACTIVITY_LOG : "generates"
 SUBMISSIONS }o--|| TEST_RESULTS : "has"
 SUBMISSIONS }|..|| PROBLEMS : "solves"
 SUBMISSIONS }o--|| CONTESTS : "participates in"
 COURSES }o--|| BATCHES : "grouped in"
 COURSES }o--|| STUDENTS : "enrolled by"
 COURSES }o--|| ENROLLMENTS : "tracked in"
 INSTRUCTORS }o--|| BATCHES : "instructs"
 INSTRUCTORS }o--|| COURSES : "teaches"
 INSTRUCTORS }o--|| CONTESTS : "hosts"
 PROBLEMS }o--|| CONTEST_PROBLEMS : "included in"
 CONTESTS }o--|| CONTEST_PROBLEMS : "contains"
 
 STUDENTS }o--|| ENROLLMENTS : "has"
 ENROLLMENTS }o--|| COURSES : "for"
 
 SUBMISSIONS }o--|| TEST_RESULTS : "evaluated by"
 
 STUDENTS }o--|| CONTEST_PROBLEMS : "attempts"
