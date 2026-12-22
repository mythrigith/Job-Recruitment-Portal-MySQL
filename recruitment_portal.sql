-- Database and tables

CREATE DATABASE recruitment_portal;

USE recruitment_portal;

SELECT DATABASE();

CREATE TABLE companies (
    company_id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(100) NOT NULL,
    industry VARCHAR(80) NOT NULL,
    location VARCHAR(100) NOT NULL
);

CREATE TABLE recruiters (
    recruiter_id INT PRIMARY KEY AUTO_INCREMENT,
    company_id INT NOT NULL,
    recruiter_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    FOREIGN KEY (company_id)
        REFERENCES companies(company_id)
);

CREATE TABLE candidates (
    candidate_id INT PRIMARY KEY AUTO_INCREMENT,
    candidate_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    city VARCHAR(80) NOT NULL,
    experience_years DECIMAL(4,1) NOT NULL
);

CREATE TABLE jobs (
    job_id INT PRIMARY KEY AUTO_INCREMENT,
    recruiter_id INT NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    salary_min DECIMAL(12,2) NOT NULL,
    salary_max DECIMAL(12,2) NOT NULL,
    posted_date DATE NOT NULL,
    deadline DATE NOT NULL,
    job_status ENUM('Open', 'Closed') DEFAULT 'Open',
    FOREIGN KEY (recruiter_id)
        REFERENCES recruiters(recruiter_id)
);

CREATE TABLE applications (
    application_id INT PRIMARY KEY AUTO_INCREMENT,
    candidate_id INT NOT NULL,
    job_id INT NOT NULL,
    applied_date DATE NOT NULL,
    status ENUM('Applied', 'Shortlisted', 'Selected',
                'Rejected', 'Withdrawn')
        NOT NULL DEFAULT 'Applied',
    FOREIGN KEY (candidate_id)
        REFERENCES candidates(candidate_id),
    FOREIGN KEY (job_id)
        REFERENCES jobs(job_id),
    UNIQUE (candidate_id, job_id)
);

CREATE TABLE interviews (
    interview_id INT PRIMARY KEY AUTO_INCREMENT,
    application_id INT NOT NULL,
    round_no INT NOT NULL,
    scheduled_at DATETIME NOT NULL,
    result ENUM('Pending', 'Passed', 'Failed')
        NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (application_id)
        REFERENCES applications(application_id),
    UNIQUE (application_id, round_no)
);

CREATE TABLE status_history (
    history_id INT PRIMARY KEY AUTO_INCREMENT,
    application_id INT NOT NULL,
    old_status VARCHAR(15),
    new_status VARCHAR(15) NOT NULL,
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (application_id)
        REFERENCES applications(application_id)
);

SHOW TABLES;

DESC companies;

DESC recruiters;

DESC candidates;

DESC jobs;

DESC applications;

DESC interviews;

DESC status_history;

-- Sample data (historical seed records, before triggers)

INSERT INTO companies VALUES
(1, 'Alpha Tech', 'IT', 'Hyderabad'),
(2, 'Beta Solutions', 'Software', 'Bangalore'),
(3, 'Gamma Systems', 'IT', 'Chennai'),
(4, 'Delta Services', 'Consulting', 'Pune'),
(5, 'Omega Technologies', 'Software', 'Mumbai');

INSERT INTO recruiters VALUES
(1, 1, 'Rahul', 'rahul@example.com'),
(2, 1, 'Priya', 'priya@example.com'),
(3, 2, 'Arjun', 'arjun@example.com'),
(4, 2, 'Sneha', 'sneha@example.com'),
(5, 3, 'Kiran', 'kiran@example.com'),
(6, 3, 'Anjali', 'anjali@example.com'),
(7, 4, 'Vikram', 'vikram@example.com'),
(8, 5, 'Divya', 'divya@example.com');

INSERT INTO candidates VALUES
(1, 'Aarohi', 'aarohi@example.com', 'Hyderabad', 0),
(2, 'Ivaan', 'ivaan@example.com', 'Chennai', 2),
(3, 'Ridhima', 'ridhima@example.com', 'Bangalore', 1),
(4, 'Rohan', 'rohan@example.com', 'Hyderabad', 3),
(5, 'Meera', 'meera@example.com', 'Pune', 0),
(6, 'Aditya', 'aditya@example.com', 'Mumbai', 2),
(7, 'Kavya', 'kavya@example.com', 'Chennai', 1),
(8, 'Varun', 'varun@example.com', 'Delhi', 4),
(9, 'Ishita', 'ishita@example.com', 'Hyderabad', 0),
(10, 'Nikhil', 'nikhil@example.com', 'Bangalore', 1);

INSERT INTO jobs VALUES
(1, 1, 'Java Developer', 'Hyderabad', 300000, 500000,
    CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'Open'),
(2, 1, 'Angular Developer', 'Hyderabad', 350000, 600000,
    CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'Open'),
(3, 2, 'SQL Developer', 'Hyderabad', 300000, 450000,
    CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'Open'),
(4, 2, 'Full Stack Developer', 'Hyderabad', 500000, 800000,
    CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'Open'),
(5, 3, 'Python Developer', 'Bangalore', 400000, 700000,
    CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'Open'),
(6, 3, 'Data Analyst', 'Bangalore', 350000, 550000,
    CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'Open'),
(7, 4, 'Software Tester', 'Bangalore', 250000, 400000,
    CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'Open'),
(8, 5, 'Backend Developer', 'Chennai', 450000, 750000,
    CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'Open'),
(9, 5, 'Frontend Developer', 'Chennai', 350000, 600000,
    CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'Open'),
(10, 6, 'Support Engineer', 'Chennai', 250000, 350000,
    CURDATE(), CURDATE(), 'Closed'),
(11, 7, 'DevOps Engineer', 'Pune', 600000, 900000,
    CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'Open'),
(12, 7, 'Cloud Engineer', 'Pune', 700000, 1000000,
    CURDATE(), CURDATE(), 'Closed');

INSERT INTO applications VALUES
(1, 1, 1, CURDATE(), 'Selected'),
(2, 2, 1, CURDATE(), 'Shortlisted'),
(3, 3, 1, CURDATE(), 'Rejected'),
(4, 4, 1, CURDATE(), 'Applied'),
(5, 1, 2, CURDATE(), 'Shortlisted'),
(6, 3, 2, CURDATE(), 'Applied'),
(7, 5, 2, CURDATE(), 'Withdrawn'),
(8, 2, 3, CURDATE(), 'Selected'),
(9, 6, 3, CURDATE(), 'Shortlisted'),
(10, 1, 4, CURDATE(), 'Applied'),
(11, 2, 4, CURDATE(), 'Applied'),
(12, 7, 4, CURDATE(), 'Shortlisted'),
(13, 1, 5, CURDATE(), 'Rejected'),
(14, 4, 5, CURDATE(), 'Shortlisted'),
(15, 3, 6, CURDATE(), 'Selected'),
(16, 5, 7, CURDATE(), 'Applied'),
(17, 9, 8, CURDATE(), 'Shortlisted'),
(18, 8, 8, CURDATE(), 'Withdrawn'),
(19, 6, 9, CURDATE(), 'Applied'),
(20, 7, 10, CURDATE(), 'Rejected');

INSERT INTO interviews VALUES
(1, 1, 1, NOW(), 'Passed'),
(2, 1, 2, NOW(), 'Passed'),
(3, 2, 1, DATE_ADD(NOW(), INTERVAL 2 DAY), 'Pending'),
(4, 5, 1, DATE_ADD(NOW(), INTERVAL 3 DAY), 'Pending'),
(5, 8, 1, NOW(), 'Passed'),
(6, 8, 2, NOW(), 'Passed'),
(7, 9, 1, DATE_ADD(NOW(), INTERVAL 4 DAY), 'Pending'),
(8, 12, 1, DATE_ADD(NOW(), INTERVAL 5 DAY), 'Pending'),
(9, 14, 1, DATE_ADD(NOW(), INTERVAL 6 DAY), 'Pending'),
(10, 15, 1, NOW(), 'Passed');

SELECT * FROM companies;

SELECT * FROM recruiters;

SELECT * FROM candidates;

SELECT * FROM jobs;

SELECT * FROM applications;

SELECT * FROM interviews;

SELECT * FROM status_history;

-- Retrieval queries

-- 1. Display candidate names, job titles, application dates and application statuses using INNER JOIN.

SELECT c.candidate_name, j.job_title,
       a.applied_date, a.status
FROM applications a
INNER JOIN candidates c
    ON a.candidate_id = c.candidate_id
INNER JOIN jobs j
    ON a.job_id = j.job_id;

-- 2. Display all job titles with their recruiter names and company names.

SELECT j.job_title, r.recruiter_name, c.company_name
FROM jobs j
INNER JOIN recruiters r
    ON j.recruiter_id = r.recruiter_id
INNER JOIN companies c
    ON r.company_id = c.company_id;

-- 3. List all candidates and their applications, including candidates who have never applied, using LEFT JOIN.

SELECT c.candidate_id, c.candidate_name,
       a.application_id, a.status
FROM candidates c
LEFT JOIN applications a
    ON c.candidate_id = a.candidate_id;

-- 4. Display all jobs and matching applications, including jobs with zero applications, using RIGHT JOIN.

SELECT j.job_id, j.job_title, a.application_id, a.status
FROM applications a
RIGHT JOIN jobs j
    ON a.job_id = j.job_id;

-- 5. List interview round numbers, scheduled dates, results, candidate names and job titles using multiple joins.

SELECT i.round_no, i.scheduled_at, i.result,
       c.candidate_name, j.job_title
FROM interviews i
INNER JOIN applications a
    ON i.application_id = a.application_id
INNER JOIN candidates c
    ON a.candidate_id = c.candidate_id
INNER JOIN jobs j
    ON a.job_id = j.job_id;

-- 6. Use a SELF JOIN to find pairs of recruiters who work for the same company. Avoid duplicate and self-pairs.

SELECT r1.recruiter_name AS recruiter_1,
       r2.recruiter_name AS recruiter_2, c.company_name
FROM recruiters r1
INNER JOIN recruiters r2
    ON r1.company_id = r2.company_id
    AND r1.recruiter_id < r2.recruiter_id
INNER JOIN companies c
    ON r1.company_id = c.company_id;

-- 7. Count applications received for each job, including jobs with zero applications.

SELECT j.job_id, j.job_title,
       COUNT(a.application_id) AS total_applications
FROM jobs j
LEFT JOIN applications a ON j.job_id = a.job_id
GROUP BY j.job_id, j.job_title
ORDER BY j.job_id;

-- 8. Count the number of distinct candidates who have applied to each company.

SELECT c.company_name,
       COUNT(DISTINCT a.candidate_id) AS total_candidates
FROM companies c
LEFT JOIN recruiters r ON c.company_id = r.company_id
LEFT JOIN jobs j ON r.recruiter_id = j.recruiter_id
LEFT JOIN applications a ON j.job_id = a.job_id
GROUP BY c.company_id, c.company_name;

-- 9. Find the average maximum annual salary of Open jobs posted by each company.

SELECT c.company_name,
       ROUND(AVG(j.salary_max), 2) AS average_max_salary
FROM companies c
INNER JOIN recruiters r ON c.company_id = r.company_id
INNER JOIN jobs j ON r.recruiter_id = j.recruiter_id
WHERE j.job_status = 'Open'
GROUP BY c.company_id, c.company_name;

-- 10. Display companies that have received more than five applications using GROUP BY and HAVING.

SELECT c.company_name,
       COUNT(a.application_id) AS total_applications
FROM companies c
INNER JOIN recruiters r ON c.company_id = r.company_id
INNER JOIN jobs j ON r.recruiter_id = j.recruiter_id
INNER JOIN applications a ON j.job_id = a.job_id
GROUP BY c.company_id, c.company_name
HAVING COUNT(a.application_id) > 5;

-- 11. For each candidate, count applications and interviews separately, avoiding overcounting when an application has multiple interviews.

SELECT c.candidate_name,
       COUNT(DISTINCT a.application_id) AS total_applications,
       COUNT(DISTINCT i.interview_id) AS total_interviews
FROM candidates c
LEFT JOIN applications a ON c.candidate_id = a.candidate_id
LEFT JOIN interviews i ON a.application_id = i.application_id
GROUP BY c.candidate_id, c.candidate_name
ORDER BY c.candidate_id;

-- 12. For each recruiter, find the number of jobs posted and the number of Selected applications, including recruiters with no jobs. Prevent double-counting jobs.

SELECT r.recruiter_name,
       COUNT(DISTINCT j.job_id) AS total_jobs,
       COUNT(CASE WHEN a.status = 'Selected'
                  THEN a.application_id END) AS selected_candidates
FROM recruiters r
LEFT JOIN jobs j ON r.recruiter_id = j.recruiter_id
LEFT JOIN applications a ON j.job_id = a.job_id
GROUP BY r.recruiter_id, r.recruiter_name
ORDER BY r.recruiter_id;

-- 13. Find jobs whose minimum annual salary is greater than the average minimum salary of all jobs.

SELECT job_id, job_title, salary_min
FROM jobs
WHERE salary_min > (SELECT AVG(salary_min) FROM jobs);

-- 14. Find candidates who have submitted at least one application for a job at a company located in Hyderabad using IN or EXISTS.

SELECT candidate_id, candidate_name
FROM candidates
WHERE candidate_id IN (
    SELECT candidate_id FROM applications
    WHERE job_id IN (
        SELECT job_id FROM jobs
        WHERE recruiter_id IN (
            SELECT recruiter_id FROM recruiters
            WHERE company_id IN (
                SELECT company_id FROM companies
                WHERE location = 'Hyderabad'
            )
        )
    )
);

-- 15. Find jobs that have never received an application using NOT EXISTS.

SELECT j.job_id, j.job_title
FROM jobs j
WHERE NOT EXISTS (
    SELECT 1 FROM applications a WHERE a.job_id = j.job_id
);

-- 16. Find candidates who applied to more jobs than the average application count among all candidates, including candidates with zero applications in the average.

SELECT c.candidate_name,
       COUNT(a.application_id) AS total_applications
FROM candidates c
LEFT JOIN applications a ON c.candidate_id = a.candidate_id
GROUP BY c.candidate_id, c.candidate_name
HAVING COUNT(a.application_id) > (
    SELECT AVG(application_count)
    FROM (
        SELECT c2.candidate_id,
               COUNT(a2.application_id) AS application_count
        FROM candidates c2
        LEFT JOIN applications a2
            ON c2.candidate_id = a2.candidate_id
        GROUP BY c2.candidate_id
    ) AS candidate_counts
);

-- 17. Find the highest-paying job(s) for each company, measured by salary_max, using a correlated subquery (include ties).

SELECT c.company_name, j.job_title, j.salary_max
FROM companies c
INNER JOIN recruiters r ON c.company_id = r.company_id
INNER JOIN jobs j ON r.recruiter_id = j.recruiter_id
WHERE j.salary_max = (
    SELECT MAX(j2.salary_max)
    FROM jobs j2
    INNER JOIN recruiters r2 ON j2.recruiter_id = r2.recruiter_id
    WHERE r2.company_id = c.company_id
);

-- 18. Find all companies that have at least one application with status Selected using a nested subquery or EXISTS.

SELECT c.company_id, c.company_name
FROM companies c
WHERE EXISTS (
    SELECT 1 FROM recruiters r
    INNER JOIN jobs j ON r.recruiter_id = j.recruiter_id
    INNER JOIN applications a ON j.job_id = a.job_id
    WHERE r.company_id = c.company_id
      AND a.status = 'Selected'
);

-- Stored procedures

-- 19. Create a stored procedure GetOpenJobsByCity that accepts a location and returns Open jobs whose deadlines have not passed.

DELIMITER $$
CREATE PROCEDURE GetOpenJobsByCity(
    IN p_location VARCHAR(100)
)
BEGIN
    SELECT job_id, job_title, location,
           salary_min, salary_max, deadline
    FROM jobs
    WHERE location = p_location
      AND job_status = 'Open'
      AND deadline >= CURDATE();
END $$
DELIMITER ;

-- 20. Create a stored procedure GetApplicantsByJob that accepts a job ID and returns candidate details and application statuses.

DELIMITER $$
CREATE PROCEDURE GetApplicantsByJob(
    IN p_job_id INT
)
BEGIN
    SELECT c.candidate_id, c.candidate_name, c.email,
           c.experience_years, a.applied_date, a.status
    FROM candidates c
    INNER JOIN applications a
        ON c.candidate_id = a.candidate_id
    WHERE a.job_id = p_job_id;
END $$
DELIMITER ;

-- 21. Create a stored procedure SubmitApplication that accepts a candidate ID and job ID; checks that both IDs exist, the job is Open and within its deadline, and no duplicate exists; inserts an Applied record or raises an error.

DELIMITER $$
CREATE PROCEDURE SubmitApplication(
    IN p_candidate_id INT,
    IN p_job_id INT
)
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM candidates
        WHERE candidate_id = p_candidate_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Candidate does not exist';
    ELSEIF NOT EXISTS (
        SELECT 1 FROM jobs WHERE job_id = p_job_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Job does not exist';
    ELSEIF NOT EXISTS (
        SELECT 1 FROM jobs
        WHERE job_id = p_job_id
          AND job_status = 'Open' AND deadline >= CURDATE()
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Job is closed or expired';
    ELSEIF EXISTS (
        SELECT 1 FROM applications
        WHERE candidate_id = p_candidate_id
          AND job_id = p_job_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Duplicate application';
    ELSE
        INSERT INTO applications
        (candidate_id, job_id, applied_date, status)
        VALUES
        (p_candidate_id, p_job_id, CURDATE(), 'Applied');
    END IF;
END $$
DELIMITER ;

-- 22. Create a stored procedure UpdateApplicationStatus that accepts an application ID and new status, validates the status, rejects changes from terminal statuses, and updates the application.

DELIMITER $$
CREATE PROCEDURE UpdateApplicationStatus(
    IN p_application_id INT,
    IN p_new_status VARCHAR(15)
)
BEGIN
    DECLARE v_old_status VARCHAR(15);
    IF NOT EXISTS (
        SELECT 1 FROM applications
        WHERE application_id = p_application_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Application does not exist';
    END IF;
    SELECT status INTO v_old_status
    FROM applications
    WHERE application_id = p_application_id;
    IF p_new_status IS NULL OR p_new_status NOT IN (
        'Applied', 'Shortlisted', 'Selected',
        'Rejected', 'Withdrawn'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid application status';
    ELSEIF v_old_status IN (
        'Selected', 'Rejected', 'Withdrawn'
    ) AND v_old_status <> p_new_status THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot change terminal status';
    ELSE
        UPDATE applications
        SET status = p_new_status
        WHERE application_id = p_application_id;
    END IF;
END $$
DELIMITER ;

-- 23. Create a stored procedure ScheduleInterview that accepts an application ID, round number and date/time; schedules a Pending interview for a Shortlisted application; and rejects invalid or duplicate rounds.

DELIMITER $$
CREATE PROCEDURE ScheduleInterview(
    IN p_application_id INT,
    IN p_round_no INT,
    IN p_scheduled_at DATETIME
)
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM applications
        WHERE application_id = p_application_id
          AND status = 'Shortlisted'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Application is not shortlisted';
    ELSEIF p_round_no IS NULL OR p_round_no <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid interview round';
    ELSEIF p_scheduled_at IS NULL
        OR p_scheduled_at <= NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid interview date';
    ELSEIF EXISTS (
        SELECT 1 FROM interviews
        WHERE application_id = p_application_id
          AND round_no = p_round_no
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Interview round already exists';
    ELSE
        INSERT INTO interviews
        (application_id, round_no, scheduled_at, result)
        VALUES
        (p_application_id, p_round_no,
         p_scheduled_at, 'Pending');
    END IF;
END $$
DELIMITER ;

-- 24. Create a stored procedure CountRecruiterJobs that accepts a recruiter ID as an IN parameter and returns the total number of jobs posted through an OUT parameter.

DELIMITER $$
CREATE PROCEDURE CountRecruiterJobs(
    IN p_recruiter_id INT,
    OUT p_total_jobs INT
)
BEGIN
    SELECT COUNT(*) INTO p_total_jobs
    FROM jobs
    WHERE recruiter_id = p_recruiter_id;
END $$
DELIMITER ;

-- Triggers

-- 25. Create a BEFORE INSERT trigger on applications to reject applications for jobs that are Closed or past their deadline. Set the initial status to Applied and verify the candidate/job exist.

DELIMITER $$
CREATE TRIGGER trg_validate_application
BEFORE INSERT ON applications
FOR EACH ROW
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM candidates
        WHERE candidate_id = NEW.candidate_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Candidate does not exist';
    ELSEIF NOT EXISTS (
        SELECT 1 FROM jobs WHERE job_id = NEW.job_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Job does not exist';
    ELSEIF NOT EXISTS (
        SELECT 1 FROM jobs
        WHERE job_id = NEW.job_id
          AND job_status = 'Open' AND deadline >= CURDATE()
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Job is closed or expired';
    END IF;
    SET NEW.status = 'Applied';
END $$
DELIMITER ;

-- 26. Create a BEFORE INSERT trigger on jobs to reject negative salaries, salary_max below salary_min or deadlines earlier than posted_date.

DELIMITER $$
CREATE TRIGGER trg_validate_job
BEFORE INSERT ON jobs
FOR EACH ROW
BEGIN
    IF NEW.salary_min < 0 OR NEW.salary_max < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Salary cannot be negative';
    ELSEIF NEW.salary_max < NEW.salary_min THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid salary range';
    ELSEIF NEW.deadline < NEW.posted_date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid job deadline';
    END IF;
END $$
DELIMITER ;

-- 27. Create an AFTER UPDATE trigger on applications that inserts the old status, new status and current timestamp into status_history only when the status changes.

DELIMITER $$
CREATE TRIGGER trg_application_status_history
AFTER UPDATE ON applications
FOR EACH ROW
BEGIN
    IF OLD.status <> NEW.status THEN
        INSERT INTO status_history
        (application_id, old_status, new_status, changed_at)
        VALUES
        (NEW.application_id, OLD.status, NEW.status, NOW());
    END IF;
END $$
DELIMITER ;

-- 28. Create a BEFORE UPDATE trigger on applications to prevent status changes once an application reaches Selected, Rejected or Withdrawn.

DELIMITER $$
CREATE TRIGGER trg_prevent_terminal_status_change
BEFORE UPDATE ON applications
FOR EACH ROW
BEGIN
    IF OLD.status IN (
        'Selected', 'Rejected', 'Withdrawn'
    ) AND OLD.status <> NEW.status THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
            'Cannot change terminal application status';
    END IF;
END $$
DELIMITER ;

-- 29. Create a BEFORE INSERT trigger on interviews to reject interviews scheduled in the past or for applications not in Shortlisted status.

DELIMITER $$
CREATE TRIGGER trg_validate_interview
BEFORE INSERT ON interviews
FOR EACH ROW
BEGIN
    IF NEW.scheduled_at <= NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid interview date';
    ELSEIF NOT EXISTS (
        SELECT 1 FROM applications
        WHERE application_id = NEW.application_id
          AND status = 'Shortlisted'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Application is not shortlisted';
    END IF;
END $$
DELIMITER ;

-- 30. Create an AFTER INSERT trigger on applications that creates an initial status_history row with old_status = NULL, the new status and the current timestamp.

DELIMITER $$
CREATE TRIGGER trg_initial_application_history
AFTER INSERT ON applications
FOR EACH ROW
BEGIN
    INSERT INTO status_history
    (application_id, old_status, new_status, changed_at)
    VALUES
    (NEW.application_id, NULL, NEW.status, NOW());
END $$
DELIMITER ;

-- Verification and workflow

SHOW PROCEDURE STATUS
WHERE Db = 'recruitment_portal';

SHOW TRIGGERS\G

START TRANSACTION;
CALL SubmitApplication(10, 11);
SELECT application_id INTO @demo_application
FROM applications WHERE candidate_id = 10 AND job_id = 11;
CALL UpdateApplicationStatus(@demo_application, 'Shortlisted');
CALL ScheduleInterview(@demo_application, 1,
                       DATE_ADD(NOW(), INTERVAL 2 DAY));
SELECT * FROM applications
WHERE application_id = @demo_application;
SELECT * FROM interviews
WHERE application_id = @demo_application;
SELECT * FROM status_history
WHERE application_id = @demo_application
ORDER BY history_id;
ROLLBACK;

SELECT 'Tables' AS object_type, COUNT(*) AS total
FROM information_schema.tables
WHERE table_schema = 'recruitment_portal'
  AND table_type = 'BASE TABLE'
UNION ALL
SELECT 'Stored Procedures', COUNT(*)
FROM information_schema.routines
WHERE routine_schema = 'recruitment_portal'
  AND routine_type = 'PROCEDURE'
UNION ALL
SELECT 'Triggers', COUNT(*)
FROM information_schema.triggers
WHERE trigger_schema = 'recruitment_portal';

SELECT 'Companies' AS table_name, COUNT(*) AS total
FROM companies
UNION ALL SELECT 'Recruiters', COUNT(*) FROM recruiters
UNION ALL SELECT 'Candidates', COUNT(*) FROM candidates
UNION ALL SELECT 'Jobs', COUNT(*) FROM jobs
UNION ALL SELECT 'Applications', COUNT(*) FROM applications
UNION ALL SELECT 'Interviews', COUNT(*) FROM interviews
UNION ALL SELECT 'Status History', COUNT(*) FROM status_history;
