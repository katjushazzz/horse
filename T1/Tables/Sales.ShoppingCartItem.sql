SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[ShoppingCartItem] (
	[ShoppingCartItemID] int IDENTITY(1, 1),
	[ShoppingCartID] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Quantity] int NOT NULL CONSTRAINT [DF_ShoppingCartItem_Quantity] DEFAULT ((1)),
	[ProductID] int NOT NULL,
	[DateCreated] datetime NOT NULL CONSTRAINT [DF_ShoppingCartItem_DateCreated] DEFAULT (getdate()),
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_ShoppingCartItem_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_ShoppingCartItem_ShoppingCartItemID] PRIMARY KEY([ShoppingCartItemID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_ShoppingCartItem_Product_ProductID] FOREIGN KEY ([ProductID])
		REFERENCES [Production].[Product] ([ProductID])
	,
	CONSTRAINT [CK_ShoppingCartItem_Quantity] CHECK (([Quantity]>=(1)))
) ON [PRIMARY]
CREATE INDEX [IX_ShoppingCartItem_ShoppingCartID_ProductID]
 ON [Sales].[ShoppingCartItem] ([ShoppingCartID], [ProductID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'ShoppingCartItem',
	@level2type = 'INDEX',
	@level2name = N'IX_ShoppingCartItem_ShoppingCartID_ProductID'
GO
CREATE STATISTICS [_WA_Sys_00000004_32767D0B]
ON [Sales].[ShoppingCartItem] ([ProductID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Contains online customer orders until the order is submitted or cancelled.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'ShoppingCartItem'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for ShoppingCartItem records.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'ShoppingCartItem',
	@level2type = 'COLUMN',
	@level2name = N'ShoppingCartItemID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Shopping cart identification number.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'ShoppingCartItem',
	@level2type = 'COLUMN',
	@level2name = N'ShoppingCartID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product quantity ordered.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'ShoppingCartItem',
	@level2type = 'COLUMN',
	@level2name = N'Quantity'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product ordered. Foreign key to Product.ProductID.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'ShoppingCartItem',
	@level2type = 'COLUMN',
	@level2name = N'ProductID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date the time the record was created.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'ShoppingCartItem',
	@level2type = 'COLUMN',
	@level2name = N'DateCreated'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'ShoppingCartItem',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'ShoppingCartItem',
	@level2type = 'INDEX',
	@level2name = N'PK_ShoppingCartItem_ShoppingCartItemID'
GO