CREATE FORCE NONEDITIONABLE VIEW "QUEST_DEV"."DM$VGMY_CLASSIFICATION_MODEL"
("PARTITION_NAME", "NAME", "NUMERIC_VALUE", "STRING_VALUE")
AS
select pname partition_name, name, to_number(nval) numeric_value, sval string_value from "DM$PPMY_CLASSIFICATION_MODEL"/*#*/ where type = 2;