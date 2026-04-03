-- ============================================================
--  PROGRAM 7: Display Employee Details for IDs 1 to 5 (FOR LOOP)
-- ============================================================
--
--  WHAT THIS PROGRAM DOES:
--  We want to display details of employees whose IDs are 1, 2, 3, 4, 5.
--  A FOR LOOP is perfect here because we know exactly
--  how many times we want to repeat (5 times).
--
--  HOW FOR LOOP WORKS:
--  FOR i = 1, 2, 3, 4, 5  (automatically increases by 1 each time)
--      Look up the employee with emp_id = i
--      Print their details
--  STOP automatically after i = 5
-- ============================================================

SET SERVEROUTPUT ON;

DECLARE
    -- Variables to hold the employee details fetched from the table
    emp_name   employees.emp_name%TYPE;   -- same data type as the column
    emp_salary employees.salary%TYPE;
    emp_dept   employees.dept_id%TYPE;

BEGIN
    -- Print a nice header
    DBMS_OUTPUT.PUT_LINE('===== Employee Details (ID 1 to 5) =====');
    DBMS_OUTPUT.PUT_LINE('ID  | Name       | Salary | Dept ID');
    DBMS_OUTPUT.PUT_LINE('----+------------+--------+--------');

    -- FOR LOOP: i goes from 1 to 5 automatically
    FOR i IN 1..5 LOOP

        -- Try to find the employee with this ID
        BEGIN
            SELECT emp_name, salary, dept_id
            INTO   emp_name, emp_salary, emp_dept
            FROM   employees
            WHERE  emp_id = i;

            -- If found, print the employee details
            DBMS_OUTPUT.PUT_LINE(
                RPAD(i, 4)         || '| ' ||
                RPAD(emp_name, 11) || '| ' ||
                RPAD(emp_salary, 7)|| '| ' ||
                emp_dept
            );

        EXCEPTION
            -- If no employee found with this ID, show a message instead of crashing
            WHEN NO_DATA_FOUND THEN
                DBMS_OUTPUT.PUT_LINE(RPAD(i, 4) || '| No employee found with this ID.');
        END;

    END LOOP;

    DBMS_OUTPUT.PUT_LINE('=========================================');
END;
/
