SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[ProductModelIllustration] (
	[ProductModelID] int NOT NULL,
	[IllustrationID] int NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_ProductModelIllustration_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_ProductModelIllustration_ProductModelID_IllustrationID] PRIMARY KEY([ProductModelID], [IllustrationID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_ProductModelIllustration_Illustration_IllustrationID] FOREIGN KEY ([IllustrationID])
		REFERENCES [Production].[Illustration] ([IllustrationID])
	,
	CONSTRAINT [FK_ProductModelIllustration_ProductModel_ProductModelID] FOREIGN KEY ([ProductModelID])
		REFERENCES [Production].[ProductModel] ([ProductModelID])
	
) ON [PRIMARY]
CREATE STATISTICS [_WA_Sys_00000002_42E1EEFE]
ON [Production].[ProductModelIllustration] ([IllustrationID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Cross-reference table mapping product models and illustrations.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductModelIllustration'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to ProductModel.ProductModelID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductModelIllustration',
	@level2type = 'COLUMN',
	@level2name = N'ProductModelID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to Illustration.IllustrationID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductModelIllustration',
	@level2type = 'COLUMN',
	@level2name = N'IllustrationID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductModelIllustration',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductModelIllustration',
	@level2type = 'INDEX',
	@level2name = N'PK_ProductModelIllustration_ProductModelID_IllustrationID'
GO