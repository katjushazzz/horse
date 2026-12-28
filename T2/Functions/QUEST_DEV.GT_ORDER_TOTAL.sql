CREATE FUNCTION QUEST_DEV.GT_ORDER_TOTAL (p_order_id NUMBER) RETURN NUMBER AS
	v_total NUMBER;
BEGIN
	SELECT o.quantity * p.price INTO v_total
	FROM quest_dev.gt_order o
	JOIN quest_dev.gt_product p ON o.product_id = p.product_id
	WHERE o.order_id = p_order_id;

	RETURN v_total;
END;
