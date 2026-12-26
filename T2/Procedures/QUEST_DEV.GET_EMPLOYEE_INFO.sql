CREATE PROCEDURE QUEST_DEV."GET_EMPLOYEE_INFO" (p_employee_id NUMBER) AS
    v_first_name VARCHAR2(50);
    v_last_name VARCHAR2(50);
BEGIN
    --comment
    SELECT first_name, last_name INTO v_first_name, v_last_name
    FROM employees
    WHERE employee_id = p_employee_id;

    DBMS_OUTPUT.PUT_LINE('Employee: ' || v_first_name || ' ' || v_last_name);
END;
