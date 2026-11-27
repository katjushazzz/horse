SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[CountryRegionCurrency] (
	[CountryRegionCode] nvarchar(3) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[CurrencyCode] nchar(3) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_CountryRegionCurrency_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_CountryRegionCurrency_CountryRegionCode_CurrencyCode] PRIMARY KEY([CountryRegionCode], [CurrencyCode]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_CountryRegionCurrency_CountryRegion_CountryRegionCode] FOREIGN KEY ([CountryRegionCode])
		REFERENCES [Person].[CountryRegion] ([CountryRegionCode])
	,
	CONSTRAINT [FK_CountryRegionCurrency_Currency_CurrencyCode] FOREIGN KEY ([CurrencyCode])
		REFERENCES [Sales].[Currency] ([CurrencyCode])
	
) ON [PRIMARY]
CREATE INDEX [IX_CountryRegionCurrency_CurrencyCode]
 ON [Sales].[CountryRegionCurrency] ([CurrencyCode])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CountryRegionCurrency',
	@level2type = 'INDEX',
	@level2name = N'IX_CountryRegionCurrency_CurrencyCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Cross-reference table mapping ISO currency codes to a country or region.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CountryRegionCurrency'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ISO code for countries and regions. Foreign key to CountryRegion.CountryRegionCode.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CountryRegionCurrency',
	@level2type = 'COLUMN',
	@level2name = N'CountryRegionCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ISO standard currency code. Foreign key to Currency.CurrencyCode.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CountryRegionCurrency',
	@level2type = 'COLUMN',
	@level2name = N'CurrencyCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CountryRegionCurrency',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CountryRegionCurrency',
	@level2type = 'INDEX',
	@level2name = N'PK_CountryRegionCurrency_CountryRegionCode_CurrencyCode'
GO