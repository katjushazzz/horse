SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[SpecialOfferProduct] (
	[SpecialOfferID] int NOT NULL,
	[ProductID] int NOT NULL,
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_SpecialOfferProduct_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_SpecialOfferProduct_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_SpecialOfferProduct_SpecialOfferID_ProductID] PRIMARY KEY([SpecialOfferID], [ProductID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_SpecialOfferProduct_Product_ProductID] FOREIGN KEY ([ProductID])
		REFERENCES [Production].[Product] ([ProductID])
	,
	CONSTRAINT [FK_SpecialOfferProduct_SpecialOffer_SpecialOfferID] FOREIGN KEY ([SpecialOfferID])
		REFERENCES [Sales].[SpecialOffer] ([SpecialOfferID])
	
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_SpecialOfferProduct_rowguid]
 ON [Sales].[SpecialOfferProduct] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOfferProduct',
	@level2type = 'INDEX',
	@level2name = N'AK_SpecialOfferProduct_rowguid'
GO
CREATE INDEX [IX_SpecialOfferProduct_ProductID]
 ON [Sales].[SpecialOfferProduct] ([ProductID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOfferProduct',
	@level2type = 'INDEX',
	@level2name = N'IX_SpecialOfferProduct_ProductID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Cross-reference table mapping products to special offer discounts.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOfferProduct'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for SpecialOfferProduct records.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOfferProduct',
	@level2type = 'COLUMN',
	@level2name = N'SpecialOfferID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product identification number. Foreign key to Product.ProductID.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOfferProduct',
	@level2type = 'COLUMN',
	@level2name = N'ProductID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOfferProduct',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOfferProduct',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOfferProduct',
	@level2type = 'INDEX',
	@level2name = N'PK_SpecialOfferProduct_SpecialOfferID_ProductID'
GO