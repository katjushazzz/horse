SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [SCTest].[Customer] (
	[CustomerID] int IDENTITY(1, 1),
	[Name] nvarchar(60) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[City] nvarchar(30) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_SCTest_Customer_ModifiedDate] DEFAULT (getdate()),
	[Country] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS,
	CONSTRAINT [PK_SCTest_Customer] PRIMARY KEY([CustomerID]) WITH (FILLFACTOR=100) ON [PRIMARY]
) ON [PRIMARY]