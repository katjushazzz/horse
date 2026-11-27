SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[ProductSubcategory] (
	[ProductSubcategoryID] int IDENTITY(1, 1),
	[ProductCategoryID] int NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_ProductSubcategory_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_ProductSubcategory_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_ProductSubcategory_ProductSubcategoryID] PRIMARY KEY([ProductSubcategoryID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_ProductSubcategory_ProductCategory_ProductCategoryID] FOREIGN KEY ([ProductCategoryID])
		REFERENCES [Production].[ProductCategory] ([ProductCategoryID])
	
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_ProductSubcategory_Name]
 ON [Production].[ProductSubcategory] ([Name])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductSubcategory',
	@level2type = 'INDEX',
	@level2name = N'AK_ProductSubcategory_Name'
GO
CREATE UNIQUE INDEX [AK_ProductSubcategory_rowguid]
 ON [Production].[ProductSubcategory] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductSubcategory',
	@level2type = 'INDEX',
	@level2name = N'AK_ProductSubcategory_rowguid'
GO
CREATE STATISTICS [_WA_Sys_00000002_4F47C5E3]
ON [Production].[ProductSubcategory] ([ProductCategoryID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product subcategories. See ProductCategory table.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductSubcategory'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for ProductSubcategory records.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductSubcategory',
	@level2type = 'COLUMN',
	@level2name = N'ProductSubcategoryID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product category identification number. Foreign key to ProductCategory.ProductCategoryID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductSubcategory',
	@level2type = 'COLUMN',
	@level2name = N'ProductCategoryID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Subcategory description.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductSubcategory',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductSubcategory',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductSubcategory',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductSubcategory',
	@level2type = 'INDEX',
	@level2name = N'PK_ProductSubcategory_ProductSubcategoryID'
GO