CREATE PACKAGE QUEST_DEV."DBMS_QUEST_STAGE_CONTEXT" AS
context_attribute VARCHAR2(100);
   FUNCTION add_context_attribute(
    context_name     IN VARCHAR2,
    function_name  IN VARCHAR2,
    return_type IN VARCHAR2)
    RETURN VARCHAR2;
END DBMS_QUEST_STAGE_CONTEXT;
