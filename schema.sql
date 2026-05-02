-- ============================================================
--  Database : fsadendexam
--  Table    : invoices
--  Run this script in MySQL Workbench or the MySQL CLI
--  before starting the Spring Boot application.
-- ============================================================

-- 1. Create (or switch to) the database
CREATE DATABASE IF NOT EXISTS fsadendexam;
USE fsadendexam;

-- 2. Drop the table if it already exists (clean slate)
DROP TABLE IF EXISTS invoices;

-- 3. Create the invoices table
--    invoice_id is provided MANUALLY — no AUTO_INCREMENT
CREATE TABLE invoices (
    invoice_id    BIGINT        NOT NULL,          -- manually assigned PK
    name          VARCHAR(100)  NOT NULL,
    invoice_date  DATE          NOT NULL,
    status        VARCHAR(30)   NOT NULL,           -- DRAFT | PENDING | PAID | CANCELLED
    customer_email VARCHAR(100),
    amount        DOUBLE,
    description   VARCHAR(255),
    PRIMARY KEY (invoice_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 4. Insert sample / seed data
INSERT INTO invoices VALUES
(1001, 'Ravi Kumar',   '2024-03-01', 'PAID',      'ravi@example.com',   15000.00, 'Web Development Services'),
(1002, 'Sneha Reddy',  '2024-03-15', 'PENDING',   'sneha@example.com',   8500.50, 'UI/UX Design'),
(1003, 'Arjun Sharma', '2024-04-01', 'DRAFT',     'arjun@example.com',  22000.00, 'Cloud Deployment Setup'),
(1004, 'Priya Singh',  '2024-04-10', 'CANCELLED', 'priya@example.com',   3200.00, 'SEO Consultation'),
(1005, 'Kiran Babu',   '2024-05-01', 'PAID',      'kiran@example.com',  47500.75, 'Full-Stack Project');

-- 5. Verify
SELECT * FROM invoices;
