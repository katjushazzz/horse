CREATE FORCE NONEDITIONABLE VIEW "QUEST_DEV"."DM$VBMY_CLASSIFICATION_MODEL"
("PARTITION_NAME", "ATTRIBUTE_NAME", "ATTRIBUTE_SUBNAME", "BIN_ID", "LOWER_BIN_BOUNDARY", "UPPER_BIN_BOUNDARY", "ATTRIBUTE_VALUE")
AS
select pname partition_name, col attribute_name, att attribute_subname, bin bin_id, lval lower_bin_boundary, hval upper_bin_boundary, val attribute_value from "DM$POMY_CLASSIFICATION_MODEL"/*#*/;