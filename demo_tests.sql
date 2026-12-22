-- Run individual test blocks after setup. Some deliberately raise errors.

USE recruitment_portal;

-- Result: 4 jobs: Java Developer, Angular Developer, SQL Developer, Full Stack Developer, while deadlines remain valid.

CALL GetOpenJobsByCity('Hyderabad');

-- Result: 4 candidates: Aarohi (Selected), Ivaan (Shortlisted), Ridhima (Rejected), Rohan (Applied).

CALL GetApplicantsByJob(1);

-- Result: New Applied record visible before rollback.

START TRANSACTION;
CALL SubmitApplication(10, 11);
SELECT * FROM applications WHERE candidate_id = 10;
ROLLBACK;

-- Result: ERROR 1644 (45000): Duplicate application

CALL SubmitApplication(1, 1);

-- Result: ERROR 1644 (45000): Job is closed or expired

CALL SubmitApplication(10, 12);

-- Result: Application 4 temporarily becomes Shortlisted.

START TRANSACTION;
CALL UpdateApplicationStatus(4, 'Shortlisted');
SELECT * FROM applications WHERE application_id = 4;
ROLLBACK;

-- Result: ERROR 1644 (45000): Cannot change terminal status

CALL UpdateApplicationStatus(1, 'Applied');

-- Result: Application 2 temporarily has two interview rounds.

START TRANSACTION;
CALL ScheduleInterview(2, 2, DATE_ADD(NOW(), INTERVAL 2 DAY));
SELECT * FROM interviews WHERE application_id = 2;
ROLLBACK;

-- Result: ERROR 1644 (45000): Interview round already exists

CALL ScheduleInterview(2, 1, DATE_ADD(NOW(), INTERVAL 2 DAY));

-- Result: 2

CALL CountRecruiterJobs(1, @total);
SELECT @total AS total_jobs;

-- Result: 0

CALL CountRecruiterJobs(8, @total);
SELECT @total AS total_jobs;

-- Result: ERROR 1644 (45000): Job is closed or expired

INSERT INTO applications
(candidate_id, job_id, applied_date, status)
VALUES (10, 12, CURDATE(), 'Applied');

-- Result: ERROR 1644 (45000): Invalid salary range

INSERT INTO jobs
(recruiter_id, job_title, location, salary_min, salary_max,
 posted_date, deadline, job_status)
VALUES (1, 'Test Developer', 'Hyderabad', 500000, 300000,
 CURDATE(), DATE_ADD(CURDATE(), INTERVAL 10 DAY), 'Open');

-- Result: Application 4: Applied -> Shortlisted (before rollback).

START TRANSACTION;
UPDATE applications SET status = 'Shortlisted'
WHERE application_id = 4;
SELECT * FROM status_history;
ROLLBACK;

-- Result: ERROR 1644 (45000): Cannot change terminal application status

UPDATE applications SET status = 'Applied'
WHERE application_id = 1;

-- Result: ERROR 1644 (45000): Invalid interview date

INSERT INTO interviews
(application_id, round_no, scheduled_at, result)
VALUES (2, 2, DATE_SUB(NOW(), INTERVAL 1 DAY), 'Pending');

-- Result: ERROR 1644 (45000): Application is not shortlisted

INSERT INTO interviews
(application_id, round_no, scheduled_at, result)
VALUES (4, 1, DATE_ADD(NOW(), INTERVAL 2 DAY), 'Pending');

-- Result: Initial status history record: NULL -> Applied (before rollback).

START TRANSACTION;
CALL SubmitApplication(10, 11);
SELECT * FROM applications WHERE candidate_id = 10;
SELECT * FROM status_history;
ROLLBACK;
