CREATE PACKAGE QUEST_DEV."MY_DBMS_SYS_CONTEXT" AS
   FUNCTION add_context_attribute(
      context_name     IN VARCHAR2,
      function_name    IN VARCHAR2,
      return_type      IN VARCHAR2)
      RETURN VARCHAR2;
END MY_DBMS_SYS_CONTEXT;
