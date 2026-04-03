-- ============================================================
--  PL/SQL Control Structure Programs
--  Topics: IF-THEN-ELSIF, CASE, Divisibility, Grades
-- ============================================================


-- ============================================================
-- PROGRAM 1: Check Whether a Number is Divisible by 5
-- ============================================================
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


-- ============================================================
-- PROGRAM 2: Grade Program with Extended Conditions
--            A : 90 - 100
--            B : 80 - 89
--            C : 70 - 79
--            D : 60 - 69
--            F : Below 60
-- ============================================================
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
    ELSIF v_marks >= 0  AND v_marks < 60 THEN
        v_grade := 'F';
    ELSE
        v_grade := '?';
        DBMS_OUTPUT.PUT_LINE('Invalid marks entered. Please enter a value between 0 and 100.');
    END IF;

    IF v_grade != '?' THEN
        DBMS_OUTPUT.PUT_LINE('Marks : ' || v_marks);
        DBMS_OUTPUT.PUT_LINE('Grade : ' || v_grade);
    END IF;
END;
/


-- ============================================================
-- PROGRAM 3: Display Day of the Week Using CASE Statement
--            1 = Monday    2 = Tuesday   3 = Wednesday
--            4 = Thursday  5 = Friday    6 = Saturday
--            7 = Sunday
-- ============================================================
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
                      ELSE        'Invalid Input'
                  END;

    DBMS_OUTPUT.PUT_LINE('Day Number : ' || v_day_num);
    DBMS_OUTPUT.PUT_LINE('Day Name   : ' || v_day_name);
END;
/


-- ============================================================
-- PROGRAM 4: Find the Largest of Three Numbers Using IF-THEN-ELSIF
-- ============================================================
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

    DBMS_OUTPUT.PUT_LINE('Number A   : ' || v_a);
    DBMS_OUTPUT.PUT_LINE('Number B   : ' || v_b);
    DBMS_OUTPUT.PUT_LINE('Number C   : ' || v_c);
    DBMS_OUTPUT.PUT_LINE('Largest    : ' || v_largest);
END;
/
