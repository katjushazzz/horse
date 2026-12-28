CREATE PROCEDURE QUEST_DEV.GT_ADD_CUSTOMER (
	p_customer_id IN NUMBER,
	p_name IN VARCHAR2,
	p_region_id IN NUMBER
) AS
BEGIN
	INSERT INTO quest_dev.gt_customer (customer_id, customer_name, region_id)
	VALUES (p_customer_id, p_name, p_region_id);
END;
