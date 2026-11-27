SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[SalesPerson] (
	[BusinessEntityID] int NOT NULL,
	[TerritoryID] int,
	[SalesQuota] money,
	[Bonus] money NOT NULL CONSTRAINT [DF_SalesPerson_Bonus] DEFAULT ((0.00)),
	[CommissionPct] smallmoney NOT NULL CONSTRAINT [DF_SalesPerson_CommissionPct] DEFAULT ((0.00)),
	[SalesYTD] money NOT NULL CONSTRAINT [DF_SalesPerson_SalesYTD] DEFAULT ((0.00)),
	[SalesLastYear] money NOT NULL CONSTRAINT [DF_SalesPerson_SalesLastYear] DEFAULT ((0.00)),
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_SalesPerson_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_SalesPerson_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_SalesPerson_BusinessEntityID] PRIMARY KEY([BusinessEntityID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_SalesPerson_Employee_BusinessEntityID] FOREIGN KEY ([BusinessEntityID])
		REFERENCES [HumanResources].[Employee] ([BusinessEntityID])
	,
	CONSTRAINT [FK_SalesPerson_SalesTerritory_TerritoryID] FOREIGN KEY ([TerritoryID])
		REFERENCES [Sales].[SalesTerritory] ([TerritoryID])
	,
	CONSTRAINT [CK_SalesPerson_Bonus] CHECK (([Bonus]>=(0.00))),
	CONSTRAINT [CK_SalesPerson_CommissionPct] CHECK (([CommissionPct]>=(0.00))),
	CONSTRAINT [CK_SalesPerson_SalesLastYear] CHECK (([SalesLastYear]>=(0.00))),
	CONSTRAINT [CK_SalesPerson_SalesQuota] CHECK (([SalesQuota]>(0.00))),
	CONSTRAINT [CK_SalesPerson_SalesYTD] CHECK (([SalesYTD]>=(0.00)))
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_SalesPerson_rowguid]
 ON [Sales].[SalesPerson] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesPerson',
	@level2type = 'INDEX',
	@level2name = N'AK_SalesPerson_rowguid'
GO
CREATE STATISTICS [_WA_Sys_00000002_03BB8E22]
ON [Sales].[SalesPerson] ([TerritoryID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Sales representative current information.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesPerson'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for SalesPerson records. Foreign key to Employee.BusinessEntityID',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesPerson',
	@level2type = 'COLUMN',
	@level2name = N'BusinessEntityID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Territory currently assigned to. Foreign key to SalesTerritory.SalesTerritoryID.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesPerson',
	@level2type = 'COLUMN',
	@level2name = N'TerritoryID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Projected yearly sales.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesPerson',
	@level2type = 'COLUMN',
	@level2name = N'SalesQuota'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Bonus due if quota is met.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesPerson',
	@level2type = 'COLUMN',
	@level2name = N'Bonus'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Commision percent received per sale.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesPerson',
	@level2type = 'COLUMN',
	@level2name = N'CommissionPct'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Sales total year to date.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesPerson',
	@level2type = 'COLUMN',
	@level2name = N'SalesYTD'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Sales total of previous year.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesPerson',
	@level2type = 'COLUMN',
	@level2name = N'SalesLastYear'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesPerson',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesPerson',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesPerson',
	@level2type = 'INDEX',
	@level2name = N'PK_SalesPerson_BusinessEntityID'
GO