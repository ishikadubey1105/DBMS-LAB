-- ============================================================
--  SETUP: Create Tables and Insert Sample Data
--  Run this file FIRST before running Programs 05-09
-- ============================================================

SET SERVEROUTPUT ON;

-- Drop tables if they already exist (for clean re-runs)
BEGIN EXECUTE IMMEDIATE 'DROP TABLE employees'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE departments'; EXCEPTION WHEN OTHERS THEN NULL; END;
/

-- Create DEPARTMENTS table
CREATE TABLE departments (
    dept_id   NUMBER PRIMARY KEY,
    dept_name VARCHAR2(50)
);

-- Create EMPLOYEES table
CREATE TABLE employees (
    emp_id     NUMBER PRIMARY KEY,
    emp_name   VARCHAR2(50),
    salary     NUMBER,
    dept_id    NUMBER
);

-- Insert sample employee records
INSERT INTO employees VALUES (1, 'Alice',  7500, 10);
INSERT INTO employees VALUES (2, 'Bob',    8200, 20);
INSERT INTO employees VALUES (3, 'Carol',  9100, 10);
INSERT INTO employees VALUES (4, 'David',  6800, 30);
INSERT INTO employees VALUES (5, 'Eve',    9500, 20);

COMMIT;

DBMS_OUTPUT.PUT_LINE('Setup complete. Tables created and sample data inserted.');
