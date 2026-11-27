SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[TransactionHistoryArchive] (
	[TransactionID] int NOT NULL,
	[ProductID] int NOT NULL,
	[ReferenceOrderID] int NOT NULL,
	[ReferenceOrderLineID] int NOT NULL CONSTRAINT [DF_TransactionHistoryArchive_ReferenceOrderLineID] DEFAULT ((0)),
	[TransactionDate] datetime NOT NULL CONSTRAINT [DF_TransactionHistoryArchive_TransactionDate] DEFAULT (getdate()),
	[TransactionType] nchar(1) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Quantity] int NOT NULL,
	[ActualCost] money NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_TransactionHistoryArchive_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_TransactionHistoryArchive_TransactionID] PRIMARY KEY([TransactionID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [CK_TransactionHistoryArchive_TransactionType] CHECK ((upper([TransactionType])='P' OR upper([TransactionType])='S' OR upper([TransactionType])='W'))
) ON [PRIMARY]
CREATE INDEX [IX_TransactionHistoryArchive_ProductID]
 ON [Production].[TransactionHistoryArchive] ([ProductID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'TransactionHistoryArchive',
	@level2type = 'INDEX',
	@level2name = N'IX_TransactionHistoryArchive_ProductID'
GO
CREATE INDEX [IX_TransactionHistoryArchive_ReferenceOrderID_ReferenceOrderLineID]
 ON [Production].[TransactionHistoryArchive] ([ReferenceOrderID], [ReferenceOrderLineID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'TransactionHistoryArchive',
	@level2type = 'INDEX',
	@level2name = N'IX_TransactionHistoryArchive_ReferenceOrderID_ReferenceOrderLineID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Transactions for previous years.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'TransactionHistoryArchive'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for TransactionHistoryArchive records.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'TransactionHistoryArchive',
	@level2type = 'COLUMN',
	@level2name = N'TransactionID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product identification number. Foreign key to Product.ProductID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'TransactionHistoryArchive',
	@level2type = 'COLUMN',
	@level2name = N'ProductID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Purchase order, sales order, or work order identification number.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'TransactionHistoryArchive',
	@level2type = 'COLUMN',
	@level2name = N'ReferenceOrderID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Line number associated with the purchase order, sales order, or work order.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'TransactionHistoryArchive',
	@level2type = 'COLUMN',
	@level2name = N'ReferenceOrderLineID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time of the transaction.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'TransactionHistoryArchive',
	@level2type = 'COLUMN',
	@level2name = N'TransactionDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'W = Work Order, S = Sales Order, P = Purchase Order',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'TransactionHistoryArchive',
	@level2type = 'COLUMN',
	@level2name = N'TransactionType'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product quantity.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'TransactionHistoryArchive',
	@level2type = 'COLUMN',
	@level2name = N'Quantity'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product cost.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'TransactionHistoryArchive',
	@level2type = 'COLUMN',
	@level2name = N'ActualCost'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'TransactionHistoryArchive',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'TransactionHistoryArchive',
	@level2type = 'INDEX',
	@level2name = N'PK_TransactionHistoryArchive_TransactionID'
GO