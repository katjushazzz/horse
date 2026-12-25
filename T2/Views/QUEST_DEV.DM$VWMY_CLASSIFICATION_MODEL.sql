CREATE FORCE NONEDITIONABLE VIEW "QUEST_DEV"."DM$VWMY_CLASSIFICATION_MODEL"
("PARTITION_NAME", "ERROR_NUMBER", "ERROR_TEXT")
AS
select pname partition_name, nval error_number, sval error_text from "DM$PPMY_CLASSIFICATION_MODEL"/*#*/ where type = 0;