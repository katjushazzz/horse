CREATE FORCE EDITIONABLE VIEW "QUEST_DEV"."EMPLOYEE_VIEW"
("EMPLOYEE_ID", "FULL_NAME")
AS
SELECT employee_id, first_name || ' ' || last_name AS full_name
FROM employees;