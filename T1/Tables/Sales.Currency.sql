SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[Currency] (
	[CurrencyCode] nchar(3) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_Currency_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_Currency_CurrencyCode] PRIMARY KEY([CurrencyCode]) WITH (FILLFACTOR=100) ON [PRIMARY]
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_Currency_Name]
 ON [Sales].[Currency] ([Name])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Currency',
	@level2type = 'INDEX',
	@level2name = N'AK_Currency_Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Lookup table containing standard ISO currencies.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Currency'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The ISO code for the Currency.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Currency',
	@level2type = 'COLUMN',
	@level2name = N'CurrencyCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Currency name.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Currency',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Currency',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Currency',
	@level2type = 'INDEX',
	@level2name = N'PK_Currency_CurrencyCode'
GO