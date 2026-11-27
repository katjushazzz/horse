SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[Customer] (
	[CustomerID] int IDENTITY(1, 1) NOT FOR REPLICATION,
	[PersonID] int,
	[StoreID] int,
	[TerritoryID] int,
	[AccountNumber] AS (isnull('AW'+[dbo].[ufnLeadingZeros]([CustomerID]),'')),
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_Customer_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_Customer_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_Customer_CustomerID] PRIMARY KEY([CustomerID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_Customer_Person_PersonID] FOREIGN KEY ([PersonID])
		REFERENCES [Person].[Person] ([BusinessEntityID])
	,
	CONSTRAINT [FK_Customer_SalesTerritory_TerritoryID] FOREIGN KEY ([TerritoryID])
		REFERENCES [Sales].[SalesTerritory] ([TerritoryID])
	,
	CONSTRAINT [FK_Customer_Store_StoreID] FOREIGN KEY ([StoreID])
		REFERENCES [Sales].[Store] ([BusinessEntityID])
	
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_Customer_AccountNumber]
 ON [Sales].[Customer] ([AccountNumber])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Customer',
	@level2type = 'INDEX',
	@level2name = N'AK_Customer_AccountNumber'
GO
CREATE UNIQUE INDEX [AK_Customer_rowguid]
 ON [Sales].[Customer] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Customer',
	@level2type = 'INDEX',
	@level2name = N'AK_Customer_rowguid'
GO
CREATE INDEX [IX_Customer_TerritoryID]
 ON [Sales].[Customer] ([TerritoryID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Customer',
	@level2type = 'INDEX',
	@level2name = N'IX_Customer_TerritoryID'
GO
CREATE STATISTICS [_WA_Sys_00000002_628FA481]
ON [Sales].[Customer] ([PersonID])
CREATE STATISTICS [_WA_Sys_00000003_628FA481]
ON [Sales].[Customer] ([StoreID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Current customer information. Also see the Person and Store tables.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Customer'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Customer',
	@level2type = 'COLUMN',
	@level2name = N'CustomerID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Foreign key to Person.BusinessEntityID',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Customer',
	@level2type = 'COLUMN',
	@level2name = N'PersonID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Foreign key to Store.BusinessEntityID',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Customer',
	@level2type = 'COLUMN',
	@level2name = N'StoreID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ID of the territory in which the customer is located. Foreign key to SalesTerritory.SalesTerritoryID.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Customer',
	@level2type = 'COLUMN',
	@level2name = N'TerritoryID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique number identifying the customer assigned by the accounting system.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Customer',
	@level2type = 'COLUMN',
	@level2name = N'AccountNumber'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Customer',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Customer',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Customer',
	@level2type = 'INDEX',
	@level2name = N'PK_Customer_CustomerID'
GO