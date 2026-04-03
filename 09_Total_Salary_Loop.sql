-- ============================================================
--  PROGRAM 9: Calculate Total Salary of All Employees Using a Loop
-- ============================================================
--
--  WHAT THIS PROGRAM DOES:
--  We go through each employee one by one using a cursor,
--  and keep adding their salary to a running total.
--  At the end, we print the total and average salary.
--
--  THINK OF IT LIKE THIS:
--  Imagine counting money from a pile of envelopes.
--  You open each envelope (= each row from cursor),
--  add the amount inside to your total,
--  and move to the next envelope — until all are done.
-- ============================================================

SET SERVEROUTPUT ON;

DECLARE
    -- Cursor to go through every employee's salary
    CURSOR all_employees IS
        SELECT emp_name, salary FROM employees;

    -- This variable keeps a running total of salaries
    -- Start at 0, and we will keep adding to it
    total_salary   NUMBER := 0;

    -- Count how many employees we have processed
    employee_count NUMBER := 0;

BEGIN
    DBMS_OUTPUT.PUT_LINE('===== Individual Salaries =====');

    -- Loop through each employee one by one
    FOR each_employee IN all_employees LOOP

        -- Add this employee's salary to our running total
        total_salary   := total_salary + each_employee.salary;

        -- Count this employee
        employee_count := employee_count + 1;

        -- Show this employee's salary
        DBMS_OUTPUT.PUT_LINE(
            RPAD(each_employee.emp_name, 15) ||
            ' earns: ' || each_employee.salary
        );

    END LOOP;

    -- Now print the final results
    DBMS_OUTPUT.PUT_LINE('================================');
    DBMS_OUTPUT.PUT_LINE('Total Employees : ' || employee_count);
    DBMS_OUTPUT.PUT_LINE('Total Salary    : ' || total_salary);
    DBMS_OUTPUT.PUT_LINE('Average Salary  : ' ||
                          ROUND(total_salary / employee_count, 2));
    DBMS_OUTPUT.PUT_LINE('================================');
END;
/
