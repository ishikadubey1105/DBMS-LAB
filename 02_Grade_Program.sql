-- ============================================================
--  PROGRAM 2: Grade Program with Extended Conditions
--  Concept   : IF-THEN-ELSIF-ELSE
--
--  Grade Scale:
--    90 - 100  =>  A
--    80 -  89  =>  B
--    70 -  79  =>  C
--    60 -  69  =>  D
--    Below 60  =>  F
-- ============================================================

SET SERVEROUTPUT ON;

DECLARE
    v_marks  NUMBER := 55;   -- Change this value to test
    v_grade  VARCHAR2(2);
BEGIN
    IF v_marks >= 90 AND v_marks <= 100 THEN
        v_grade := 'A';
    ELSIF v_marks >= 80 AND v_marks < 90 THEN
        v_grade := 'B';
    ELSIF v_marks >= 70 AND v_marks < 80 THEN
        v_grade := 'C';
    ELSIF v_marks >= 60 AND v_marks < 70 THEN
        v_grade := 'D';
    ELSIF v_marks >= 0 AND v_marks < 60 THEN
        v_grade := 'F';
    ELSE
        DBMS_OUTPUT.PUT_LINE('Invalid marks. Enter a value between 0 and 100.');
        v_grade := NULL;
    END IF;

    IF v_grade IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE('Marks : ' || v_marks);
        DBMS_OUTPUT.PUT_LINE('Grade : ' || v_grade);
    END IF;
END;
/
