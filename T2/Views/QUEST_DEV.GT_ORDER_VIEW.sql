CREATE VIEW QUEST_DEV.GT_ORDER_VIEW
(ORDER_ID, CUSTOMER_NAME, PRODUCT_NAME, QUANTITY, AMOUNT)
AS
SELECT o.order_id, c.customer_name, p.product_name, o.quantity, o.quantity * p.price
FROM quest_dev.gt_order o
JOIN quest_dev.gt_customer c ON o.customer_id = c.customer_id
JOIN quest_dev.gt_product p ON o.product_id = p.product_id;
