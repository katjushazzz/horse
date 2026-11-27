SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Purchasing].[ProductVendor] (
	[ProductID] int NOT NULL,
	[BusinessEntityID] int NOT NULL,
	[AverageLeadTime] int NOT NULL,
	[StandardPrice] money NOT NULL,
	[LastReceiptCost] money,
	[LastReceiptDate] datetime,
	[MinOrderQty] int NOT NULL,
	[MaxOrderQty] int NOT NULL,
	[OnOrderQty] int,
	[UnitMeasureCode] nchar(3) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_ProductVendor_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_ProductVendor_ProductID_BusinessEntityID] PRIMARY KEY([ProductID], [BusinessEntityID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_ProductVendor_Product_ProductID] FOREIGN KEY ([ProductID])
		REFERENCES [Production].[Product] ([ProductID])
	,
	CONSTRAINT [FK_ProductVendor_UnitMeasure_UnitMeasureCode] FOREIGN KEY ([UnitMeasureCode])
		REFERENCES [Production].[UnitMeasure] ([UnitMeasureCode])
	,
	CONSTRAINT [FK_ProductVendor_Vendor_BusinessEntityID] FOREIGN KEY ([BusinessEntityID])
		REFERENCES [Purchasing].[Vendor] ([BusinessEntityID])
	,
	CONSTRAINT [CK_ProductVendor_AverageLeadTime] CHECK (([AverageLeadTime]>=(1))),
	CONSTRAINT [CK_ProductVendor_LastReceiptCost] CHECK (([LastReceiptCost]>(0.00))),
	CONSTRAINT [CK_ProductVendor_MaxOrderQty] CHECK (([MaxOrderQty]>=(1))),
	CONSTRAINT [CK_ProductVendor_MinOrderQty] CHECK (([MinOrderQty]>=(1))),
	CONSTRAINT [CK_ProductVendor_OnOrderQty] CHECK (([OnOrderQty]>=(0))),
	CONSTRAINT [CK_ProductVendor_StandardPrice] CHECK (([StandardPrice]>(0.00)))
) ON [PRIMARY]
CREATE INDEX [IX_ProductVendor_BusinessEntityID]
 ON [Purchasing].[ProductVendor] ([BusinessEntityID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor',
	@level2type = 'INDEX',
	@level2name = N'IX_ProductVendor_BusinessEntityID'
GO
CREATE INDEX [IX_ProductVendor_UnitMeasureCode]
 ON [Purchasing].[ProductVendor] ([UnitMeasureCode])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor',
	@level2type = 'INDEX',
	@level2name = N'IX_ProductVendor_UnitMeasureCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Cross-reference table mapping vendors with the products they supply.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to Product.ProductID.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor',
	@level2type = 'COLUMN',
	@level2name = N'ProductID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to Vendor.BusinessEntityID.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor',
	@level2type = 'COLUMN',
	@level2name = N'BusinessEntityID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The average span of time (in days) between placing an order with the vendor and receiving the purchased product.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor',
	@level2type = 'COLUMN',
	@level2name = N'AverageLeadTime'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The vendor''s usual selling price.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor',
	@level2type = 'COLUMN',
	@level2name = N'StandardPrice'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The selling price when last purchased.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor',
	@level2type = 'COLUMN',
	@level2name = N'LastReceiptCost'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date the product was last received by the vendor.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor',
	@level2type = 'COLUMN',
	@level2name = N'LastReceiptDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The maximum quantity that should be ordered.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor',
	@level2type = 'COLUMN',
	@level2name = N'MinOrderQty'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The minimum quantity that should be ordered.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor',
	@level2type = 'COLUMN',
	@level2name = N'MaxOrderQty'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The quantity currently on order.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor',
	@level2type = 'COLUMN',
	@level2name = N'OnOrderQty'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The product''s unit of measure.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor',
	@level2type = 'COLUMN',
	@level2name = N'UnitMeasureCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ProductVendor',
	@level2type = 'INDEX',
	@level2name = N'PK_ProductVendor_ProductID_BusinessEntityID'
GO