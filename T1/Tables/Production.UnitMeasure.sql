SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[UnitMeasure] (
	[UnitMeasureCode] nchar(3) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_UnitMeasure_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_UnitMeasure_UnitMeasureCode] PRIMARY KEY([UnitMeasureCode]) WITH (FILLFACTOR=100) ON [PRIMARY]
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_UnitMeasure_Name]
 ON [Production].[UnitMeasure] ([Name])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'UnitMeasure',
	@level2type = 'INDEX',
	@level2name = N'AK_UnitMeasure_Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unit of measure lookup table.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'UnitMeasure'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'UnitMeasure',
	@level2type = 'COLUMN',
	@level2name = N'UnitMeasureCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unit of measure description.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'UnitMeasure',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'UnitMeasure',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'UnitMeasure',
	@level2type = 'INDEX',
	@level2name = N'PK_UnitMeasure_UnitMeasureCode'
GO