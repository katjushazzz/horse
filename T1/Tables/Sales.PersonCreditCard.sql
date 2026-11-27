SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[PersonCreditCard] (
	[BusinessEntityID] int NOT NULL,
	[CreditCardID] int NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_PersonCreditCard_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_PersonCreditCard_BusinessEntityID_CreditCardID] PRIMARY KEY([BusinessEntityID], [CreditCardID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_PersonCreditCard_CreditCard_CreditCardID] FOREIGN KEY ([CreditCardID])
		REFERENCES [Sales].[CreditCard] ([CreditCardID])
	,
	CONSTRAINT [FK_PersonCreditCard_Person_BusinessEntityID] FOREIGN KEY ([BusinessEntityID])
		REFERENCES [Person].[Person] ([BusinessEntityID])
	
) ON [PRIMARY]
CREATE STATISTICS [_WA_Sys_00000002_17036CC0]
ON [Sales].[PersonCreditCard] ([CreditCardID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Cross-reference table mapping people to their credit card information in the CreditCard table. ',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'PersonCreditCard'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Business entity identification number. Foreign key to Person.BusinessEntityID.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'PersonCreditCard',
	@level2type = 'COLUMN',
	@level2name = N'BusinessEntityID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Credit card identification number. Foreign key to CreditCard.CreditCardID.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'PersonCreditCard',
	@level2type = 'COLUMN',
	@level2name = N'CreditCardID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'PersonCreditCard',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'PersonCreditCard',
	@level2type = 'INDEX',
	@level2name = N'PK_PersonCreditCard_BusinessEntityID_CreditCardID'
GO