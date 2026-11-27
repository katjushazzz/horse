SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[CurrencyRate] (
	[CurrencyRateID] int IDENTITY(1, 1),
	[CurrencyRateDate] datetime NOT NULL,
	[FromCurrencyCode] nchar(3) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[ToCurrencyCode] nchar(3) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[AverageRate] money NOT NULL,
	[EndOfDayRate] money NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_CurrencyRate_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_CurrencyRate_CurrencyRateID] PRIMARY KEY([CurrencyRateID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_CurrencyRate_Currency_FromCurrencyCode] FOREIGN KEY ([FromCurrencyCode])
		REFERENCES [Sales].[Currency] ([CurrencyCode])
	,
	CONSTRAINT [FK_CurrencyRate_Currency_ToCurrencyCode] FOREIGN KEY ([ToCurrencyCode])
		REFERENCES [Sales].[Currency] ([CurrencyCode])
	
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_CurrencyRate_CurrencyRateDate_FromCurrencyCode_ToCurrencyCode]
 ON [Sales].[CurrencyRate] ([CurrencyRateDate], [FromCurrencyCode], [ToCurrencyCode])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CurrencyRate',
	@level2type = 'INDEX',
	@level2name = N'AK_CurrencyRate_CurrencyRateDate_FromCurrencyCode_ToCurrencyCode'
GO
CREATE STATISTICS [_WA_Sys_00000003_60A75C0F]
ON [Sales].[CurrencyRate] ([FromCurrencyCode])
CREATE STATISTICS [_WA_Sys_00000004_60A75C0F]
ON [Sales].[CurrencyRate] ([ToCurrencyCode])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Currency exchange rates.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CurrencyRate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for CurrencyRate records.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CurrencyRate',
	@level2type = 'COLUMN',
	@level2name = N'CurrencyRateID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the exchange rate was obtained.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CurrencyRate',
	@level2type = 'COLUMN',
	@level2name = N'CurrencyRateDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Exchange rate was converted from this currency code.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CurrencyRate',
	@level2type = 'COLUMN',
	@level2name = N'FromCurrencyCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Exchange rate was converted to this currency code.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CurrencyRate',
	@level2type = 'COLUMN',
	@level2name = N'ToCurrencyCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Average exchange rate for the day.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CurrencyRate',
	@level2type = 'COLUMN',
	@level2name = N'AverageRate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Final exchange rate for the day.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CurrencyRate',
	@level2type = 'COLUMN',
	@level2name = N'EndOfDayRate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CurrencyRate',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CurrencyRate',
	@level2type = 'INDEX',
	@level2name = N'PK_CurrencyRate_CurrencyRateID'
GO