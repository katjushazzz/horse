SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE [HumanResources].[EmployeePayHistory1]
(
	[BusinessEntityID] int NOT NULL,
	[RateChangeDate] datetime NOT NULL,
	[Rate] money NOT NULL,
	[PayFrequency] tinyint NOT NULL,
	[ModifiedDate] datetime NOT NULL
) ON [PRIMARY];
