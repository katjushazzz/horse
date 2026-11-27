SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[ProductDocument] (
	[ProductID] int NOT NULL,
	[DocumentNode] hierarchyid NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_ProductDocument_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_ProductDocument_ProductID_DocumentNode] PRIMARY KEY([ProductID], [DocumentNode]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_ProductDocument_Document_DocumentNode] FOREIGN KEY ([DocumentNode])
		REFERENCES [Production].[Document] ([DocumentNode])
	,
	CONSTRAINT [FK_ProductDocument_Product_ProductID] FOREIGN KEY ([ProductID])
		REFERENCES [Production].[Product] ([ProductID])
	
) ON [PRIMARY]
CREATE STATISTICS [_WA_Sys_00000002_3493CFA7]
ON [Production].[ProductDocument] ([DocumentNode])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Cross-reference table mapping products to related product documents.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductDocument'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product identification number. Foreign key to Product.ProductID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductDocument',
	@level2type = 'COLUMN',
	@level2name = N'ProductID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Document identification number. Foreign key to Document.DocumentNode.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductDocument',
	@level2type = 'COLUMN',
	@level2name = N'DocumentNode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductDocument',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductDocument',
	@level2type = 'INDEX',
	@level2name = N'PK_ProductDocument_ProductID_DocumentNode'
GO