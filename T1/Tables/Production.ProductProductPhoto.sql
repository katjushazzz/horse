SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[ProductProductPhoto] (
	[ProductID] int NOT NULL,
	[ProductPhotoID] int NOT NULL,
	[Primary] [dbo].[Flag] NOT NULL CONSTRAINT [DF_ProductProductPhoto_Primary] DEFAULT ((0)),
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_ProductProductPhoto_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_ProductProductPhoto_ProductID_ProductPhotoID] PRIMARY KEY NONCLUSTERED([ProductID], [ProductPhotoID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_ProductProductPhoto_Product_ProductID] FOREIGN KEY ([ProductID])
		REFERENCES [Production].[Product] ([ProductID])
	,
	CONSTRAINT [FK_ProductProductPhoto_ProductPhoto_ProductPhotoID] FOREIGN KEY ([ProductPhotoID])
		REFERENCES [Production].[ProductPhoto] ([ProductPhotoID])
	
) ON [PRIMARY]
CREATE STATISTICS [_WA_Sys_00000002_489AC854]
ON [Production].[ProductProductPhoto] ([ProductPhotoID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Cross-reference table mapping products and product photos.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductProductPhoto'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product identification number. Foreign key to Product.ProductID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductProductPhoto',
	@level2type = 'COLUMN',
	@level2name = N'ProductID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product photo identification number. Foreign key to ProductPhoto.ProductPhotoID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductProductPhoto',
	@level2type = 'COLUMN',
	@level2name = N'ProductPhotoID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'0 = Photo is not the principal image. 1 = Photo is the principal image.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductProductPhoto',
	@level2type = 'COLUMN',
	@level2name = N'Primary'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductProductPhoto',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductProductPhoto',
	@level2type = 'INDEX',
	@level2name = N'PK_ProductProductPhoto_ProductID_ProductPhotoID'
GO