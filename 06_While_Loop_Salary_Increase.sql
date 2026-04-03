-- ============================================================
--  PROGRAM 6: Keep Increasing Salaries Until Everyone Earns 10,000
-- ============================================================
--
--  WHAT THIS PROGRAM DOES:
--  Some employees earn less than 10,000.
--  We keep giving everyone a 10% raise, again and again,
--  until every single employee's salary is at least 10,000.
--
--  HOW THE WHILE LOOP WORKS:
--  WHILE (someone still earns less than 10,000):
--      Give everyone a 10% raise
--      Check the lowest salary again
--  STOP when everyone earns >= 10,000
-- ============================================================

SET SERVEROUTPUT ON;

DECLARE
    -- We check the lowest salary to decide if we should keep looping
    lowest_salary  NUMBER;

    -- Count how many raises we gave in total
    number_of_raises NUMBER := 0;

BEGIN
    -- Step 1: Find out what the current minimum (lowest) salary is
    SELECT MIN(salary) INTO lowest_salary FROM employees;

    DBMS_OUTPUT.PUT_LINE('Salaries before raises:');
    DBMS_OUTPUT.PUT_LINE('Lowest salary right now = ' || lowest_salary);
    DBMS_OUTPUT.PUT_LINE('------------------------------------');

    -- Step 2: Keep looping as long as the lowest salary is below 10,000
    WHILE lowest_salary < 10000 LOOP

        -- Give every employee a 10% raise
        -- ROUND() makes sure salary stays a clean number (no decimals)
        UPDATE employees
        SET salary = ROUND(salary * 1.10);

        -- Count this raise
        number_of_raises := number_of_raises + 1;

        -- Check the new lowest salary after this raise
        SELECT MIN(salary) INTO lowest_salary FROM employees;

        DBMS_OUTPUT.PUT_LINE('After raise #' || number_of_raises ||
                             ' --> Lowest salary is now: ' || lowest_salary);
    END LOOP;

    -- Save changes
    COMMIT;

    DBMS_OUTPUT.PUT_LINE('------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Great! Everyone now earns at least 10,000.');
    DBMS_OUTPUT.PUT_LINE('Total number of raises given: ' || number_of_raises);
END;
/
