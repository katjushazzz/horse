CREATE VIEW QUEST_DEV.GT_CUSTOMER_VIEW
(CUSTOMER_ID, CUSTOMER_NAME, REGION_NAME)
AS
SELECT c.customer_id, c.customer_name, r.region_name
FROM quest_dev.gt_customer c
LEFT JOIN quest_dev.gt_region r ON c.region_id = r.region_id;
