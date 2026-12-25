CREATE FORCE EDITIONABLE VIEW "QUEST_DEV"."T1_VW_EMPLOYEES"
("EMP_ID", "EMP_NAME", "DEPT_NAME")
AS
SELECT e.emp_id, e.emp_name, d.dept_name
FROM t1_employee e
JOIN t1_department d ON e.dept_id = d.dept_id;