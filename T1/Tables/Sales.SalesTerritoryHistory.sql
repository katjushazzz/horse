SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[SalesTerritoryHistory] (
	[BusinessEntityID] int NOT NULL,
	[TerritoryID] int NOT NULL,
	[StartDate] datetime NOT NULL,
	[EndDate] datetime,
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_SalesTerritoryHistory_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_SalesTerritoryHistory_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_SalesTerritoryHistory_BusinessEntityID_StartDate_TerritoryID] PRIMARY KEY([BusinessEntityID], [StartDate], [TerritoryID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_SalesTerritoryHistory_SalesPerson_BusinessEntityID] FOREIGN KEY ([BusinessEntityID])
		REFERENCES [Sales].[SalesPerson] ([BusinessEntityID])
	,
	CONSTRAINT [FK_SalesTerritoryHistory_SalesTerritory_TerritoryID] FOREIGN KEY ([TerritoryID])
		REFERENCES [Sales].[SalesTerritory] ([TerritoryID])
	,
	CONSTRAINT [CK_SalesTerritoryHistory_EndDate] CHECK (([EndDate]>=[StartDate] OR [EndDate] IS NULL))
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_SalesTerritoryHistory_rowguid]
 ON [Sales].[SalesTerritoryHistory] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritoryHistory',
	@level2type = 'INDEX',
	@level2name = N'AK_SalesTerritoryHistory_rowguid'
GO
CREATE STATISTICS [_WA_Sys_00000002_24285DB4]
ON [Sales].[SalesTerritoryHistory] ([TerritoryID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Sales representative transfers to other sales territories.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritoryHistory'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. The sales rep.  Foreign key to SalesPerson.BusinessEntityID.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritoryHistory',
	@level2type = 'COLUMN',
	@level2name = N'BusinessEntityID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Territory identification number. Foreign key to SalesTerritory.SalesTerritoryID.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritoryHistory',
	@level2type = 'COLUMN',
	@level2name = N'TerritoryID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Date the sales representive started work in the territory.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritoryHistory',
	@level2type = 'COLUMN',
	@level2name = N'StartDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date the sales representative left work in the territory.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritoryHistory',
	@level2type = 'COLUMN',
	@level2name = N'EndDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritoryHistory',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritoryHistory',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritoryHistory',
	@level2type = 'INDEX',
	@level2name = N'PK_SalesTerritoryHistory_BusinessEntityID_StartDate_TerritoryID'
GO