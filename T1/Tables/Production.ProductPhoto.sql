SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[ProductPhoto] (
	[ProductPhotoID] int IDENTITY(1, 1),
	[ThumbNailPhoto] varbinary(max),
	[ThumbnailPhotoFileName] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[LargePhoto] varbinary(max),
	[LargePhotoFileName] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_ProductPhoto_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_ProductPhoto_ProductPhotoID] PRIMARY KEY([ProductPhotoID]) WITH (FILLFACTOR=100) ON [PRIMARY]
) ON [PRIMARY]
 TEXTIMAGE_ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product images.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductPhoto'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for ProductPhoto records.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductPhoto',
	@level2type = 'COLUMN',
	@level2name = N'ProductPhotoID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Small image of the product.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductPhoto',
	@level2type = 'COLUMN',
	@level2name = N'ThumbNailPhoto'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Small image file name.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductPhoto',
	@level2type = 'COLUMN',
	@level2name = N'ThumbnailPhotoFileName'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Large image of the product.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductPhoto',
	@level2type = 'COLUMN',
	@level2name = N'LargePhoto'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Large image file name.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductPhoto',
	@level2type = 'COLUMN',
	@level2name = N'LargePhotoFileName'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductPhoto',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductPhoto',
	@level2type = 'INDEX',
	@level2name = N'PK_ProductPhoto_ProductPhotoID'
GO