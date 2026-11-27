SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[BillOfMaterials] (
	[BillOfMaterialsID] int IDENTITY(1, 1),
	[ProductAssemblyID] int,
	[ComponentID] int NOT NULL,
	[StartDate] datetime NOT NULL CONSTRAINT [DF_BillOfMaterials_StartDate] DEFAULT (getdate()),
	[EndDate] datetime,
	[UnitMeasureCode] nchar(3) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[BOMLevel] smallint NOT NULL,
	[PerAssemblyQty] decimal(8, 2) NOT NULL CONSTRAINT [DF_BillOfMaterials_PerAssemblyQty] DEFAULT ((1.00)),
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_BillOfMaterials_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_BillOfMaterials_BillOfMaterialsID] PRIMARY KEY NONCLUSTERED([BillOfMaterialsID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_BillOfMaterials_Product_ComponentID] FOREIGN KEY ([ComponentID])
		REFERENCES [Production].[Product] ([ProductID])
	,
	CONSTRAINT [FK_BillOfMaterials_Product_ProductAssemblyID] FOREIGN KEY ([ProductAssemblyID])
		REFERENCES [Production].[Product] ([ProductID])
	,
	CONSTRAINT [FK_BillOfMaterials_UnitMeasure_UnitMeasureCode] FOREIGN KEY ([UnitMeasureCode])
		REFERENCES [Production].[UnitMeasure] ([UnitMeasureCode])
	,
	CONSTRAINT [CK_BillOfMaterials_BOMLevel] CHECK (([ProductAssemblyID] IS NULL AND [BOMLevel]=(0) AND [PerAssemblyQty]=(1.00) OR [ProductAssemblyID] IS NOT NULL AND [BOMLevel]>=(1))),
	CONSTRAINT [CK_BillOfMaterials_EndDate] CHECK (([EndDate]>[StartDate] OR [EndDate] IS NULL)),
	CONSTRAINT [CK_BillOfMaterials_PerAssemblyQty] CHECK (([PerAssemblyQty]>=(1.00))),
	CONSTRAINT [CK_BillOfMaterials_ProductAssemblyID] CHECK (([ProductAssemblyID]<>[ComponentID]))
) ON [PRIMARY]
CREATE UNIQUE CLUSTERED INDEX [AK_BillOfMaterials_ProductAssemblyID_ComponentID_StartDate]
 ON [Production].[BillOfMaterials] ([ProductAssemblyID], [ComponentID], [StartDate])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'BillOfMaterials',
	@level2type = 'INDEX',
	@level2name = N'AK_BillOfMaterials_ProductAssemblyID_ComponentID_StartDate'
GO
CREATE INDEX [IX_BillOfMaterials_UnitMeasureCode]
 ON [Production].[BillOfMaterials] ([UnitMeasureCode])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'BillOfMaterials',
	@level2type = 'INDEX',
	@level2name = N'IX_BillOfMaterials_UnitMeasureCode'
GO
CREATE STATISTICS [_WA_Sys_00000003_44FF419A]
ON [Production].[BillOfMaterials] ([ComponentID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Items required to make bicycles and bicycle subassemblies. It identifies the heirarchical relationship between a parent product and its components.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'BillOfMaterials'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for BillOfMaterials records.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'BillOfMaterials',
	@level2type = 'COLUMN',
	@level2name = N'BillOfMaterialsID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Parent product identification number. Foreign key to Product.ProductID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'BillOfMaterials',
	@level2type = 'COLUMN',
	@level2name = N'ProductAssemblyID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Component identification number. Foreign key to Product.ProductID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'BillOfMaterials',
	@level2type = 'COLUMN',
	@level2name = N'ComponentID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date the component started being used in the assembly item.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'BillOfMaterials',
	@level2type = 'COLUMN',
	@level2name = N'StartDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date the component stopped being used in the assembly item.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'BillOfMaterials',
	@level2type = 'COLUMN',
	@level2name = N'EndDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Standard code identifying the unit of measure for the quantity.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'BillOfMaterials',
	@level2type = 'COLUMN',
	@level2name = N'UnitMeasureCode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Indicates the depth the component is from its parent (AssemblyID).',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'BillOfMaterials',
	@level2type = 'COLUMN',
	@level2name = N'BOMLevel'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Quantity of the component needed to create the assembly.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'BillOfMaterials',
	@level2type = 'COLUMN',
	@level2name = N'PerAssemblyQty'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'BillOfMaterials',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'BillOfMaterials',
	@level2type = 'INDEX',
	@level2name = N'PK_BillOfMaterials_BillOfMaterialsID'
GO