-- ============================================================
--  PROGRAM 4: Find the Largest of Three Numbers
--  Concept   : IF-THEN-ELSIF
-- ============================================================

SET SERVEROUTPUT ON;

DECLARE
    v_a       NUMBER := 45;   -- Change these values to test
    v_b       NUMBER := 78;
    v_c       NUMBER := 62;
    v_largest NUMBER;
BEGIN
    IF v_a >= v_b AND v_a >= v_c THEN
        v_largest := v_a;
    ELSIF v_b >= v_a AND v_b >= v_c THEN
        v_largest := v_b;
    ELSE
        v_largest := v_c;
    END IF;

    DBMS_OUTPUT.PUT_LINE('Number A : ' || v_a);
    DBMS_OUTPUT.PUT_LINE('Number B : ' || v_b);
    DBMS_OUTPUT.PUT_LINE('Number C : ' || v_c);
    DBMS_OUTPUT.PUT_LINE('-----------------------');
    DBMS_OUTPUT.PUT_LINE('Largest  : ' || v_largest);
END;
/
