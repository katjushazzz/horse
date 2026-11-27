SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[ProductInventory] (
	[ProductID] int NOT NULL,
	[LocationID] smallint NOT NULL,
	[Shelf] nvarchar(10) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Bin] tinyint NOT NULL,
	[Quantity] smallint NOT NULL CONSTRAINT [DF_ProductInventory_Quantity] DEFAULT ((0)),
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_ProductInventory_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_ProductInventory_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_ProductInventory_ProductID_LocationID] PRIMARY KEY([ProductID], [LocationID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_ProductInventory_Location_LocationID] FOREIGN KEY ([LocationID])
		REFERENCES [Production].[Location] ([LocationID])
	,
	CONSTRAINT [FK_ProductInventory_Product_ProductID] FOREIGN KEY ([ProductID])
		REFERENCES [Production].[Product] ([ProductID])
	,
	CONSTRAINT [CK_ProductInventory_Bin] CHECK (([Bin]>=(0) AND [Bin]<=(100))),
	CONSTRAINT [CK_ProductInventory_Shelf] CHECK (([Shelf] like '[A-Za-z]' OR [Shelf]='N/A'))
) ON [PRIMARY]
CREATE STATISTICS [_WA_Sys_00000002_367C1819]
ON [Production].[ProductInventory] ([LocationID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product inventory information.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductInventory'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product identification number. Foreign key to Product.ProductID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductInventory',
	@level2type = 'COLUMN',
	@level2name = N'ProductID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Inventory location identification number. Foreign key to Location.LocationID. ',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductInventory',
	@level2type = 'COLUMN',
	@level2name = N'LocationID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Storage compartment within an inventory location.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductInventory',
	@level2type = 'COLUMN',
	@level2name = N'Shelf'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Storage container on a shelf in an inventory location.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductInventory',
	@level2type = 'COLUMN',
	@level2name = N'Bin'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Quantity of products in the inventory location.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductInventory',
	@level2type = 'COLUMN',
	@level2name = N'Quantity'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductInventory',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductInventory',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductInventory',
	@level2type = 'INDEX',
	@level2name = N'PK_ProductInventory_ProductID_LocationID'
GO