SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[CreditCard] (
	[CreditCardID] int IDENTITY(1, 1),
	[CardType] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[CardNumber] nvarchar(25) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[ExpMonth] tinyint NOT NULL,
	[ExpYear] smallint NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_CreditCard_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_CreditCard_CreditCardID] PRIMARY KEY([CreditCardID]) WITH (FILLFACTOR=100) ON [PRIMARY]
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_CreditCard_CardNumber]
 ON [Sales].[CreditCard] ([CardNumber])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CreditCard',
	@level2type = 'INDEX',
	@level2name = N'AK_CreditCard_CardNumber'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Customer credit card information.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CreditCard'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for CreditCard records.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CreditCard',
	@level2type = 'COLUMN',
	@level2name = N'CreditCardID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Credit card name.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CreditCard',
	@level2type = 'COLUMN',
	@level2name = N'CardType'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Credit card number.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CreditCard',
	@level2type = 'COLUMN',
	@level2name = N'CardNumber'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Credit card expiration month.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CreditCard',
	@level2type = 'COLUMN',
	@level2name = N'ExpMonth'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Credit card expiration year.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CreditCard',
	@level2type = 'COLUMN',
	@level2name = N'ExpYear'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CreditCard',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'CreditCard',
	@level2type = 'INDEX',
	@level2name = N'PK_CreditCard_CreditCardID'
GO