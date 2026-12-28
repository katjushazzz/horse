CREATE VIEW QUEST_DEV.GT_BROKEN_VIEW
(CUSTOMER_ID, PHONE)
AS
SELECT c.customer_id, c.phone
FROM quest_dev.gt_customer c;
