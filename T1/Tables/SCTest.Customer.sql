SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [SCTest].[Customer] (
    [CustomerID] int IDENTITY(1, 1) NOT NULL,
    [Name] nvarchar(100) NOT NULL,
    [City] nvarchar(30) NULL,
    [ModifiedDate] datetime NOT NULL CONSTRAINT [DF_SCTest_Customer_ModifiedDate] DEFAULT (getdate()),
    [Region] nvarchar(50) NULL,
    CONSTRAINT [PK_SCTest_Customer] PRIMARY KEY CLUSTERED ([CustomerID])
) ON [PRIMARY]
