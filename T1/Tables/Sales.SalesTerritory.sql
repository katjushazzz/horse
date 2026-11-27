SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[SalesTerritory] (
	[TerritoryID] int IDENTITY(1, 1),
	[Name] [dbo].[Name] NOT NULL,
	[CountryRegionCode] nvarchar(3) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Group] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[SalesYTD] money NOT NULL CONSTRAINT [DF_SalesTerritory_SalesYTD] DEFAULT ((0.00)),
	[SalesLastYear] money NOT NULL CONSTRAINT [DF_SalesTerritory_SalesLastYear] DEFAULT ((0.00)),
	[CostYTD] money NOT NULL CONSTRAINT [DF_SalesTerritory_CostYTD] DEFAULT ((0.00)),
	[CostLastYear] money NOT NULL CONSTRAINT [DF_SalesTerritory_CostLastYear] DEFAULT ((0.00)),
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_SalesTerritory_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_SalesTerritory_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_SalesTerritory_TerritoryID] PRIMARY KEY([TerritoryID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_SalesTerritory_CountryRegion_CountryRegionCode] FOREIGN KEY ([CountryRegionCode])
		REFERENCES [Person].[CountryRegion] ([CountryRegionCode])
	,
	CONSTRAINT [CK_SalesTerritory_CostLastYear] CHECK (([CostLastYear]>=(0.00))),
	CONSTRAINT [CK_SalesTerritory_CostYTD] CHECK (([CostYTD]>=(0.00))),
	CONSTRAINT [CK_SalesTerritory_SalesLastYear] CHECK (([SalesLastYear]>=(0.00))),
	CONSTRAINT [CK_SalesTerritory_SalesYTD] CHECK (([SalesYTD]>=(0.00)))
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_SalesTerritory_Name]
 ON [Sales].[SalesTerritory] ([Name])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritory',
	@level2type = 'INDEX',
	@level2name = N'AK_SalesTerritory_Name'
GO
CREATE UNIQUE INDEX [AK_SalesTerritory_rowguid]
 ON [Sales].[SalesTerritory] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritory',
	@level2type = 'INDEX',
	@level2name = N'AK_SalesTerritory_rowguid'
GO
CREATE STATISTICS [_WA_Sys_00000003_19AACF41]
ON [Sales].[SalesTerritory] ([CountryRegionCode])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Sales territory lookup table.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritory'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for SalesTerritory records.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritory',
	@level2type = 'COLUMN',
	@level2name = N'TerritoryID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Sales territory description',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritory',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ISO standard country or region code. Foreign key to CountryRegion.CountryRegionCode. ',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritory',
	@level2type = 'COLUMN',
	@level2name = N'CountryRegionCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Geographic area to which the sales territory belong.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritory',
	@level2type = 'COLUMN',
	@level2name = N'Group'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Sales in the territory year to date.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritory',
	@level2type = 'COLUMN',
	@level2name = N'SalesYTD'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Sales in the territory the previous year.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritory',
	@level2type = 'COLUMN',
	@level2name = N'SalesLastYear'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Business costs in the territory year to date.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritory',
	@level2type = 'COLUMN',
	@level2name = N'CostYTD'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Business costs in the territory the previous year.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritory',
	@level2type = 'COLUMN',
	@level2name = N'CostLastYear'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritory',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritory',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTerritory',
	@level2type = 'INDEX',
	@level2name = N'PK_SalesTerritory_TerritoryID'
GO