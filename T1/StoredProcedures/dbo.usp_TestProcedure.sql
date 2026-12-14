SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO

/*
Comment
*/
CREATE PROCEDURE dbo.usp_TestProcedure
AS
BEGIN
DECLARE @Total INT;

SELECT @Total = COUNT
FROM dbo.Products
WHERE IsActive = 1;

PRINT 'Total active products: ' + CAST(@Total AS VARCHAR(10));
END;
GO
