-- ============================================================
--  PROGRAM 1: Check Whether a Number is Divisible by 5
--  Concept   : IF-THEN-ELSE, MOD function
-- ============================================================

SET SERVEROUTPUT ON;

DECLARE
    v_num NUMBER := 25;   -- Change this value to test
BEGIN
    IF MOD(v_num, 5) = 0 THEN
        DBMS_OUTPUT.PUT_LINE(v_num || ' is divisible by 5.');
    ELSE
        DBMS_OUTPUT.PUT_LINE(v_num || ' is NOT divisible by 5.');
    END IF;
END;
/
