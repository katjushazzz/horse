CREATE FORCE NONEDITIONABLE VIEW "QUEST_DEV"."DM$VSMY_CLASSIFICATION_MODEL"
("PARTITION_NAME", "SETTING_NAME", "SETTING_VALUE")
AS
select pname partition_name, name setting_name, coalesce(sval, to_char(nval, 'TM9', 'NLS_NUMERIC_CHARACTERS=''.,''')) setting_value from "DM$PPMY_CLASSIFICATION_MODEL"/*#*/ where type = 1;