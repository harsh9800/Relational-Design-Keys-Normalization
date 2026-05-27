1-> Duplicate Names:
"Nitin Mehta" appears twice: S0017 (B006) and S0022 (B006)
"Ananya Pillai" appears twice: S0012 (B004) and S0023 (B001)
"Harsh Das" and "Harsh Roy" - similar names suggesting potential family relationships
Design Issue: Storing full names creates redundancy and makes it impossible to track individuals with identical names without additional identifiers.

2-> Email Address Patterns:
ravi.no-at-symbol.codejudge.edu (S0018) - obvious data entry error
Multiple emails follow the same pattern: firstname.lastname + number + @codejudge.edu
Example: vivaan.gupta001@codejudge.edu, harsh.das002@codejudge.edu
Design Issue: Email generation logic is embedded in the data itself, making it hard to modify the email format without updating all records.

3-> Batch Information Scattered:
Batch IDs (B001, B002, B003, B004, B005, B006) appear throughout the dataset
No batch details (instructor, start date, duration) are stored
Multiple students reference the same batch ID
Design Issue: Batch information is scattered across student records instead of being centralized.

Improvements Through Table Separation
1-> Extract Batch Information:
Current: Batch data is implicit (only batch_id exists) Improved: Create Batches table with:

sql


Batches (
  batch_id PK,
  batch_name,
  instructor_id,
  start_date,
  duration_months,
  instructor_contact
)
Justification:

Eliminates data duplication (batch info stored once, referenced many times)
Allows batch-level operations (batch performance analysis, instructor assignments)
Enables batch-specific features (batch communication, batch management)
2-> Extract Instructor Information:
Current: Instructor information is embedded in roll_number patterns and email domains Improved: Create Instructors table:

sql


Instructors (
  instructor_id PK,
  instructor_name,
  email,
  phone,
  specialization,
  hire_date
)
Justification:

Centralizes instructor data for easier management
Enables instructor performance tracking
Supports instructor-student relationship management
Reduces email domain redundancy
Functional Dependencies and Partial Dependencies
1-> Partial Dependency in Student Data:


student_id → roll_number, admission_date, batch_id
batch_id → instructor_id (not stored)
admission_date → expected_graduation_year
Analysis:

student_id determines all student attributes (good)
But batch_id should determine instructor_id (transitively dependent)
admission_date functionally determines expected_graduation_year based on program duration
2-> Multi-valued Dependency:


student_id, course_id → enrollment_date, status, grade
Analysis:

In the implied Enrollments table, a student-course combination has multiple attributes
These attributes are functionally dependent on the composite key (student_id, course_id)
Normalization Analysis
1NF (First Normal Form): YES
All attributes contain atomic (indivisible) values
No repeating groups or arrays
Each cell contains a single value
2NF (Second Normal Form): PARTIALLY
Issues: Partial dependencies exist
batch_id → instructor_id (if instructor info were in students table)
admission_date → graduation_year (based on program duration)
Fixed: The current design mostly avoids partial dependencies by keeping batch info separate
3NF (Third Normal Form):YES
No transitive dependencies
All non-key attributes depend directly on the primary key
Example: enrollment_status depends directly on student_id, not through another attribute
Trade-offs in Design Decisions
1-> Simplicity vs. Normalization:
Trade-off: Keeping some data in the students table instead of fully normalizing

Decision:

Keep enrollment_status in students table for simplicity
Justification: Frequent access to student status makes denormalization acceptable for performance
2-> Composite Key vs. Surrogate Key:
Trade-off: Using student_id (surrogate) vs. roll_number (natural) as primary key

Decision:

Use student_id as primary key, roll_number as alternate key
Justification: Surrogate keys are more stable than natural keys that might change
3-> Email Storage vs. Email Generation:
Trade-off: Storing actual emails vs. generating them on the fly

Decision:

Store actual emails with validation
Justification: Emails are user-specific and might change; storing them provides flexibility
4-> Data Completeness vs. Performance:
Trade-off: Normalizing all data vs. denormalizing for performance

Decision:

Normalize core entities (students, batches, courses)
Keep some denormalized fields (like student status)
Justification: Balance between data integrity and query performance
Recommended Improvements
1-> Add Data Validation Constraints:
sql


ALTER TABLE students ADD CONSTRAINT chk_email 
CHECK (email LIKE '%@codejudge.edu');
2-> Create Computed Column:
sql


ALTER TABLE students ADD COLUMN program_duration 
AS (graduation_year - YEAR(admission_date)) PERSISTED;
3-> Add Audit Trail:
sql


CREATE TABLE student_history (
  history_id PK,
  student_id FK,
  changed_at,
  field_name,
  old_value,
  new_value
);
4-> Implement Soft Deletes:
sql

ALTER TABLE students ADD COLUMN deleted_at NULL;
This analysis shows that while the current design is mostly well-normalized (achieves 3NF), there are opportunities for improvement in data validation, auditability, and handling of functional dependencies. The trade-offs made prioritize usability and performance while maintaining data integrity.