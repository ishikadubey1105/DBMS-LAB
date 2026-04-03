-- ============================================================
--  PROGRAM 5: Insert 5 Departments Using a LOOP
-- ============================================================
--
--  WHAT THIS PROGRAM DOES:
--  We want to add 5 departments to the departments table.
--  Instead of writing 5 separate INSERT statements,
--  we use a LOOP that repeats 5 times automatically.
--
--  HOW THE LOOP WORKS:
--  1. Start with counter = 1
--  2. Insert a department with that counter number
--  3. Add 1 to the counter
--  4. If counter goes above 5, STOP
--  5. Otherwise, go back to step 2
-- ============================================================

SET SERVEROUTPUT ON;

DECLARE
    -- This counter keeps track of which department we are inserting
    counter NUMBER := 1;

BEGIN
    -- Keep looping until we say EXIT
    LOOP
        -- Insert a new department row into the table
        -- dept_id = counter value, dept_name = "Department_1", "Department_2", etc.
        INSERT INTO departments (dept_id, dept_name)
        VALUES (counter, 'Department_' || counter);

        -- Tell the user what was just inserted
        DBMS_OUTPUT.PUT_LINE('Inserted: Department_' || counter);

        -- Move to the next number
        counter := counter + 1;

        -- Stop the loop once we have inserted 5 departments
        EXIT WHEN counter > 5;
    END LOOP;

    -- Save all inserts permanently to the database
    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Done! All 5 departments have been inserted.');
END;
/
