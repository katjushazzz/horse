SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[Product] (
	[ProductID] int IDENTITY(1, 1),
	[Name] [dbo].[Name] NOT NULL,
	[ProductNumber] nvarchar(25) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[MakeFlag] [dbo].[Flag] NOT NULL CONSTRAINT [DF_Product_MakeFlag] DEFAULT ((1)),
	[FinishedGoodsFlag] [dbo].[Flag] NOT NULL CONSTRAINT [DF_Product_FinishedGoodsFlag] DEFAULT ((1)),
	[Color] nvarchar(15) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[SafetyStockLevel] smallint NOT NULL,
	[ReorderPoint] smallint NOT NULL,
	[StandardCost] money NOT NULL,
	[ListPrice] money NOT NULL,
	[Size] nvarchar(5) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[SizeUnitMeasureCode] nchar(3) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[WeightUnitMeasureCode] nchar(3) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[Weight] decimal(8, 2),
	[DaysToManufacture] int NOT NULL,
	[ProductLine] nchar(2) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[Class] nchar(2) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[Style] nchar(2) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[ProductSubcategoryID] int,
	[ProductModelID] int,
	[SellStartDate] datetime NOT NULL,
	[SellEndDate] datetime,
	[DiscontinuedDate] datetime,
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_Product_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_Product_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_Product_ProductID] PRIMARY KEY([ProductID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_Product_ProductModel_ProductModelID] FOREIGN KEY ([ProductModelID])
		REFERENCES [Production].[ProductModel] ([ProductModelID])
	,
	CONSTRAINT [FK_Product_ProductSubcategory_ProductSubcategoryID] FOREIGN KEY ([ProductSubcategoryID])
		REFERENCES [Production].[ProductSubcategory] ([ProductSubcategoryID])
	,
	CONSTRAINT [FK_Product_UnitMeasure_SizeUnitMeasureCode] FOREIGN KEY ([SizeUnitMeasureCode])
		REFERENCES [Production].[UnitMeasure] ([UnitMeasureCode])
	,
	CONSTRAINT [FK_Product_UnitMeasure_WeightUnitMeasureCode] FOREIGN KEY ([WeightUnitMeasureCode])
		REFERENCES [Production].[UnitMeasure] ([UnitMeasureCode])
	,
	CONSTRAINT [CK_Product_Class] CHECK ((upper([Class])='H' OR upper([Class])='M' OR upper([Class])='L' OR [Class] IS NULL)),
	CONSTRAINT [CK_Product_DaysToManufacture] CHECK (([DaysToManufacture]>=(0))),
	CONSTRAINT [CK_Product_ListPrice] CHECK (([ListPrice]>=(0.00))),
	CONSTRAINT [CK_Product_ProductLine] CHECK ((upper([ProductLine])='R' OR upper([ProductLine])='M' OR upper([ProductLine])='T' OR upper([ProductLine])='S' OR [ProductLine] IS NULL)),
	CONSTRAINT [CK_Product_ReorderPoint] CHECK (([ReorderPoint]>(0))),
	CONSTRAINT [CK_Product_SafetyStockLevel] CHECK (([SafetyStockLevel]>(0))),
	CONSTRAINT [CK_Product_SellEndDate] CHECK (([SellEndDate]>=[SellStartDate] OR [SellEndDate] IS NULL)),
	CONSTRAINT [CK_Product_StandardCost] CHECK (([StandardCost]>=(0.00))),
	CONSTRAINT [CK_Product_Style] CHECK ((upper([Style])='U' OR upper([Style])='M' OR upper([Style])='W' OR [Style] IS NULL)),
	CONSTRAINT [CK_Product_Weight] CHECK (([Weight]>(0.00)))
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_Product_Name]
 ON [Production].[Product] ([Name])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'INDEX',
	@level2name = N'AK_Product_Name'
GO
CREATE UNIQUE INDEX [AK_Product_ProductNumber]
 ON [Production].[Product] ([ProductNumber])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'INDEX',
	@level2name = N'AK_Product_ProductNumber'
GO
CREATE UNIQUE INDEX [AK_Product_rowguid]
 ON [Production].[Product] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'INDEX',
	@level2name = N'AK_Product_rowguid'
GO
CREATE STATISTICS [_WA_Sys_0000000C_1CBC4616]
ON [Production].[Product] ([SizeUnitMeasureCode])
CREATE STATISTICS [_WA_Sys_0000000D_1CBC4616]
ON [Production].[Product] ([WeightUnitMeasureCode])
CREATE STATISTICS [_WA_Sys_00000013_1CBC4616]
ON [Production].[Product] ([ProductSubcategoryID])
CREATE STATISTICS [_WA_Sys_00000014_1CBC4616]
ON [Production].[Product] ([ProductModelID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Products sold or used in the manfacturing of sold products.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for Product records.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'ProductID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Name of the product.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique product identification number.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'ProductNumber'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'0 = Product is purchased, 1 = Product is manufactured in-house.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'MakeFlag'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'0 = Product is not a salable item. 1 = Product is salable.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'FinishedGoodsFlag'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product color.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'Color'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Minimum inventory quantity. ',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'SafetyStockLevel'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Inventory level that triggers a purchase order or work order. ',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'ReorderPoint'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Standard cost of the product.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'StandardCost'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Selling price.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'ListPrice'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product size.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'Size'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unit of measure for Size column.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'SizeUnitMeasureCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unit of measure for Weight column.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'WeightUnitMeasureCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product weight.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'Weight'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Number of days required to manufacture the product.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'DaysToManufacture'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'R = Road, M = Mountain, T = Touring, S = Standard',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'ProductLine'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'H = High, M = Medium, L = Low',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'Class'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'W = Womens, M = Mens, U = Universal',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'Style'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product is a member of this product subcategory. Foreign key to ProductSubCategory.ProductSubCategoryID. ',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'ProductSubcategoryID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product is a member of this product model. Foreign key to ProductModel.ProductModelID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'ProductModelID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date the product was available for sale.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'SellStartDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date the product was no longer available for sale.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'SellEndDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date the product was discontinued.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'DiscontinuedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Product',
	@level2type = 'INDEX',
	@level2name = N'PK_Product_ProductID'
GO