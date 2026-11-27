SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[SalesReason] (
	[SalesReasonID] int IDENTITY(1, 1),
	[Name] [dbo].[Name] NOT NULL,
	[ReasonType] [dbo].[Name] NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_SalesReason_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_SalesReason_SalesReasonID] PRIMARY KEY([SalesReasonID]) WITH (FILLFACTOR=100) ON [PRIMARY]
) ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Lookup table of customer purchase reasons.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesReason'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for SalesReason records.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesReason',
	@level2type = 'COLUMN',
	@level2name = N'SalesReasonID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Sales reason description.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesReason',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Category the sales reason belongs to.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesReason',
	@level2type = 'COLUMN',
	@level2name = N'ReasonType'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesReason',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesReason',
	@level2type = 'INDEX',
	@level2name = N'PK_SalesReason_SalesReasonID'
GO