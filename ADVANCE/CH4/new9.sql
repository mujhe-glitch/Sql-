/*
DECLARE
    NAME1 VARCHAR2(20);
    DOB1 DATE;
    NAME2 VARCHAR2(20);
    DOB2 DATE;
BEGIN
    
    NAME1 := '&ENTER_NAME1:';
    DOB1 := TO_DATE('&ENTER_DOB1:', 'DD-MON-YY');
    NAME2 := '&ENTER_NAME2:';
    DOB2 := TO_DATE('&ENTER_DOB2:', 'DD-MON-YY');
        
    IF DOB1 < DOB2 THEN
        DBMS_OUTPUT.PUT_LINE(NAME1 || ' (' || DOB1 || ') IS OLDER THAN ' || NAME2 || ' (' || DOB2 || ').');
    ELSIF DOB2 < DOB1 THEN
        DBMS_OUTPUT.PUT_LINE(NAME2 || ' (' || DOB2 || ') IS OLDER THAN ' || NAME1 || ' (' || DOB1 || ').');
    ELSE
        DBMS_OUTPUT.PUT_LINE(NAME1 || ' AND ' || NAME2 || ' ARE OF THE SAME AGE.');
    END IF;
END;
/
*/

DECLARE
    NAME1 VARCHAR2(20);
    DOB1 DATE;
    NAME2 VARCHAR2(20);
    DOB2 DATE;
BEGIN
    -- Prompt for user input (name and DOB)
    NAME1 := '&ENTER_NAME1';  -- Name 1 input
    DOB1 := TO_DATE('&ENTER_DOB1', 'DD-MON-YY');  -- Date 1 input (must be in format DD-MON-YY, e.g., 15-DEC-85)
    
    NAME2 := '&ENTER_NAME2';  -- Name 2 input
    DOB2 := TO_DATE('&ENTER_DOB2', 'DD-MON-YY');  -- Date 2 input (must be in format DD-MON-YY, e.g., 25-JUN-90)
    
    -- Compare the dates and print appropriate message
    IF DOB1 < DOB2 THEN
        DBMS_OUTPUT.PUT_LINE(NAME1 || ' (' || TO_CHAR(DOB1, 'DD-MON-YY') || ') IS OLDER THAN ' || NAME2 || ' (' || TO_CHAR(DOB2, 'DD-MON-YY') || ').');
    ELSIF DOB2 < DOB1 THEN
        DBMS_OUTPUT.PUT_LINE(NAME2 || ' (' || TO_CHAR(DOB2, 'DD-MON-YY') || ') IS OLDER THAN ' || NAME1 || ' (' || TO_CHAR(DOB1, 'DD-MON-YY') || ').');
    ELSE
        DBMS_OUTPUT.PUT_LINE(NAME1 || ' AND ' || NAME2 || ' ARE OF THE SAME AGE.');
    END IF;
END;
/
