SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Person].[StateProvince] (
	[StateProvinceID] int IDENTITY(1, 1),
	[StateProvinceCode] nchar(3) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[CountryRegionCode] nvarchar(3) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[IsOnlyStateProvinceFlag] [dbo].[Flag] NOT NULL CONSTRAINT [DF_StateProvince_IsOnlyStateProvinceFlag] DEFAULT ((1)),
	[Name] [dbo].[Name] NOT NULL,
	[TerritoryID] int NOT NULL,
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_StateProvince_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_StateProvince_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_StateProvince_StateProvinceID] PRIMARY KEY([StateProvinceID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_StateProvince_CountryRegion_CountryRegionCode] FOREIGN KEY ([CountryRegionCode])
		REFERENCES [Person].[CountryRegion] ([CountryRegionCode])
	,
	CONSTRAINT [FK_StateProvince_SalesTerritory_TerritoryID] FOREIGN KEY ([TerritoryID])
		REFERENCES [Sales].[SalesTerritory] ([TerritoryID])
	
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_StateProvince_Name]
 ON [Person].[StateProvince] ([Name])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'StateProvince',
	@level2type = 'INDEX',
	@level2name = N'AK_StateProvince_Name'
GO
CREATE UNIQUE INDEX [AK_StateProvince_rowguid]
 ON [Person].[StateProvince] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'StateProvince',
	@level2type = 'INDEX',
	@level2name = N'AK_StateProvince_rowguid'
GO
CREATE UNIQUE INDEX [AK_StateProvince_StateProvinceCode_CountryRegionCode]
 ON [Person].[StateProvince] ([StateProvinceCode], [CountryRegionCode])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'StateProvince',
	@level2type = 'INDEX',
	@level2name = N'AK_StateProvince_StateProvinceCode_CountryRegionCode'
GO
CREATE STATISTICS [_WA_Sys_00000003_42ACE4D4]
ON [Person].[StateProvince] ([CountryRegionCode])
CREATE STATISTICS [_WA_Sys_00000006_42ACE4D4]
ON [Person].[StateProvince] ([TerritoryID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'State and province lookup table.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'StateProvince'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for StateProvince records.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'StateProvince',
	@level2type = 'COLUMN',
	@level2name = N'StateProvinceID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ISO standard state or province code.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'StateProvince',
	@level2type = 'COLUMN',
	@level2name = N'StateProvinceCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ISO standard country or region code. Foreign key to CountryRegion.CountryRegionCode. ',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'StateProvince',
	@level2type = 'COLUMN',
	@level2name = N'CountryRegionCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'0 = StateProvinceCode exists. 1 = StateProvinceCode unavailable, using CountryRegionCode.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'StateProvince',
	@level2type = 'COLUMN',
	@level2name = N'IsOnlyStateProvinceFlag'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'State or province description.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'StateProvince',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ID of the territory in which the state or province is located. Foreign key to SalesTerritory.SalesTerritoryID.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'StateProvince',
	@level2type = 'COLUMN',
	@level2name = N'TerritoryID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'StateProvince',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'StateProvince',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'StateProvince',
	@level2type = 'INDEX',
	@level2name = N'PK_StateProvince_StateProvinceID'
GO