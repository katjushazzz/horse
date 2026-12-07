SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE SCTest.GetCustomer
    @CustomerID int
AS
BEGIN
    SET NOCOUNT ON;
    SELECT CustomerID, Name, City
    FROM SCTest.Customer
    WHERE CustomerID = @CustomerID;
END;
GO