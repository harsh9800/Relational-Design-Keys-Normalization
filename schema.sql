CREATE TABLE students (
    student_id VARCHAR(10) PRIMARY KEY,
    roll_number VARCHAR(20) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    batch_id VARCHAR(10),
    admission_date DATE,
    enrollment_status VARCHAR(20),
    graduation_year INT
);

CREATE TABLE batches (
    batch_id VARCHAR(10) PRIMARY KEY,
    batch_code VARCHAR(50) UNIQUE NOT NULL,
    program VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    batch_status VARCHAR(20)
);

CREATE TABLE courses (
    course_id VARCHAR(10) PRIMARY KEY,
    course_code VARCHAR(20) NOT NULL,
    course_title VARCHAR(100) NOT NULL,
    course_status VARCHAR(20),
    credit_hours INT
);

CREATE TABLE enrollments (
    enrollment_id VARCHAR(10) PRIMARY KEY,
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    enrolled_on DATE,
    enrollment_status VARCHAR(20),
    final_grade CHAR(1)
);

CREATE TABLE problems (
    problem_id VARCHAR(10) PRIMARY KEY,
    course_id VARCHAR(10) NOT NULL,
    problem_code VARCHAR(20) NOT NULL,
    title VARCHAR(100) NOT NULL,
    difficulty VARCHAR(20),
    max_score INT,
    created_at DATE,
    is_active INT
);

CREATE TABLE test_cases (
    test_case_id VARCHAR(10) PRIMARY KEY,
    problem_id VARCHAR(10) NOT NULL,
    case_no INT NOT NULL,
    input_label TEXT NOT NULL,
    expected_output_label TEXT NOT NULL,
    points INT,
    is_hidden INT
);

CREATE TABLE contests (
    contest_id VARCHAR(10) PRIMARY KEY,
    course_id VARCHAR(20) NOT NULL,
    contest_title VARCHAR(100) NOT NULL,
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    contest_status VARCHAR(20)
);

CREATE TABLE submissions (
    submission_id VARCHAR(20),
    student_id VARCHAR(10) NOT NULL,
    problem_id VARCHAR(10) NOT NULL,
    contest_id VARCHAR(10),
    language VARCHAR(20),
    submitted_at TIMESTAMP,
    status VARCHAR(50),
    score INTEGER,
    runtime_ms INTEGER
);