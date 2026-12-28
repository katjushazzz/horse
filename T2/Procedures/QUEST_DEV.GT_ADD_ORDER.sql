CREATE PROCEDURE QUEST_DEV.GT_ADD_ORDER (
	p_order_id IN NUMBER,
	p_customer_id IN NUMBER,
	p_product_id IN NUMBER,
	p_quantity IN NUMBER
) AS
BEGIN
	INSERT INTO quest_dev.gt_order (order_id, customer_id, product_id, quantity)
	VALUES (p_order_id, p_customer_id, p_product_id, p_quantity);
END;
