SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[ProductModelProductDescriptionCulture] (
	[ProductModelID] int NOT NULL,
	[ProductDescriptionID] int NOT NULL,
	[CultureID] nchar(6) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_ProductModelProductDescriptionCulture_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_ProductModelProductDescriptionCulture_ProductModelID_ProductDescriptionID_CultureID] PRIMARY KEY([ProductModelID], [ProductDescriptionID], [CultureID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_ProductModelProductDescriptionCulture_Culture_CultureID] FOREIGN KEY ([CultureID])
		REFERENCES [Production].[Culture] ([CultureID])
	,
	CONSTRAINT [FK_ProductModelProductDescriptionCulture_ProductDescription_ProductDescriptionID] FOREIGN KEY ([ProductDescriptionID])
		REFERENCES [Production].[ProductDescription] ([ProductDescriptionID])
	,
	CONSTRAINT [FK_ProductModelProductDescriptionCulture_ProductModel_ProductModelID] FOREIGN KEY ([ProductModelID])
		REFERENCES [Production].[ProductModel] ([ProductModelID])
	
) ON [PRIMARY]
CREATE STATISTICS [_WA_Sys_00000002_44CA3770]
ON [Production].[ProductModelProductDescriptionCulture] ([ProductDescriptionID])
CREATE STATISTICS [_WA_Sys_00000003_44CA3770]
ON [Production].[ProductModelProductDescriptionCulture] ([CultureID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Cross-reference table mapping product descriptions and the language the description is written in.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductModelProductDescriptionCulture'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to ProductModel.ProductModelID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductModelProductDescriptionCulture',
	@level2type = 'COLUMN',
	@level2name = N'ProductModelID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to ProductDescription.ProductDescriptionID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductModelProductDescriptionCulture',
	@level2type = 'COLUMN',
	@level2name = N'ProductDescriptionID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Culture identification number. Foreign key to Culture.CultureID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductModelProductDescriptionCulture',
	@level2type = 'COLUMN',
	@level2name = N'CultureID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductModelProductDescriptionCulture',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductModelProductDescriptionCulture',
	@level2type = 'INDEX',
	@level2name = N'PK_ProductModelProductDescriptionCulture_ProductModelID_ProductDescriptionID_CultureID'
GO