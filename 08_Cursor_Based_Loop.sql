-- ============================================================
--  PROGRAM 8: Print Employee Names and Salaries Using a CURSOR
-- ============================================================
--
--  WHAT IS A CURSOR?
--  A cursor is like a pointer that goes through each row
--  of a query result one by one.
--  Think of it like reading a list line by line.
--
--  WHAT THIS PROGRAM DOES:
--  We fetch ALL employees from the table using a cursor,
--  and print each employee's name and salary one by one.
--
--  HOW CURSOR FOR LOOP WORKS:
--  - Oracle opens the cursor automatically
--  - Each loop gives us one row stored in "each_employee"
--  - We use each_employee.emp_name, each_employee.salary to read data
--  - Oracle closes the cursor automatically when done
-- ============================================================

SET SERVEROUTPUT ON;

DECLARE
    -- Define a cursor: this is the SELECT query whose rows we will loop through
    CURSOR employee_list IS
        SELECT emp_id, emp_name, salary
        FROM   employees
        ORDER BY emp_id;   -- show employees in order of their ID

BEGIN
    DBMS_OUTPUT.PUT_LINE('===== Employee Name and Salary List =====');
    DBMS_OUTPUT.PUT_LINE('ID  | Name          | Salary');
    DBMS_OUTPUT.PUT_LINE('----+---------------+-------');

    -- Cursor FOR LOOP: each_employee holds one row at a time
    FOR each_employee IN employee_list LOOP

        -- Print this employee's details
        DBMS_OUTPUT.PUT_LINE(
            RPAD(each_employee.emp_id,   4)  || '| ' ||
            RPAD(each_employee.emp_name, 14) || '| ' ||
            each_employee.salary
        );

    END LOOP;
    -- Cursor is closed automatically here — no need to close it manually

    DBMS_OUTPUT.PUT_LINE('=========================================');
    DBMS_OUTPUT.PUT_LINE('All employee records have been displayed.');
END;
/
