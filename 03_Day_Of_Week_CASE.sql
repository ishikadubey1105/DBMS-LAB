-- ============================================================
--  PROGRAM 3: Display Day of the Week Using CASE Statement
--  Concept   : CASE expression
--
--  Input Mapping:
--    1 => Monday    2 => Tuesday    3 => Wednesday
--    4 => Thursday  5 => Friday     6 => Saturday
--    7 => Sunday
-- ============================================================

SET SERVEROUTPUT ON;

DECLARE
    v_day_num  NUMBER      := 3;   -- Change value (1-7) to test
    v_day_name VARCHAR2(15);
BEGIN
    v_day_name := CASE v_day_num
                      WHEN 1 THEN 'Monday'
                      WHEN 2 THEN 'Tuesday'
                      WHEN 3 THEN 'Wednesday'
                      WHEN 4 THEN 'Thursday'
                      WHEN 5 THEN 'Friday'
                      WHEN 6 THEN 'Saturday'
                      WHEN 7 THEN 'Sunday'
                      ELSE        'Invalid Input! Enter a number between 1 and 7.'
                  END;

    DBMS_OUTPUT.PUT_LINE('Day Number : ' || v_day_num);
    DBMS_OUTPUT.PUT_LINE('Day Name   : ' || v_day_name);
END;
/
