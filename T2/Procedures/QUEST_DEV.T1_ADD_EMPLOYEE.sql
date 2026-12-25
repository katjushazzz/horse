CREATE PROCEDURE QUEST_DEV.t1_add_employee (
    p_name     IN t1_employee.emp_name%TYPE,
    p_dept_id  IN t1_employee.dept_id%TYPE
) AS
BEGIN
    INSERT INTO t1_employee (emp_name, dept_id)
    VALUES (p_name, p_dept_id);
END;
