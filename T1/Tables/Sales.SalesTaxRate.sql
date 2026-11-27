SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[SalesTaxRate] (
	[SalesTaxRateID] int IDENTITY(1, 1),
	[StateProvinceID] int NOT NULL,
	[TaxType] tinyint NOT NULL,
	[TaxRate] smallmoney NOT NULL CONSTRAINT [DF_SalesTaxRate_TaxRate] DEFAULT ((0.00)),
	[Name] [dbo].[Name] NOT NULL,
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_SalesTaxRate_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_SalesTaxRate_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_SalesTaxRate_SalesTaxRateID] PRIMARY KEY([SalesTaxRateID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_SalesTaxRate_StateProvince_StateProvinceID] FOREIGN KEY ([StateProvinceID])
		REFERENCES [Person].[StateProvince] ([StateProvinceID])
	,
	CONSTRAINT [CK_SalesTaxRate_TaxType] CHECK (([TaxType]>=(1) AND [TaxType]<=(3)))
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_SalesTaxRate_rowguid]
 ON [Sales].[SalesTaxRate] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTaxRate',
	@level2type = 'INDEX',
	@level2name = N'AK_SalesTaxRate_rowguid'
GO
CREATE UNIQUE INDEX [AK_SalesTaxRate_StateProvinceID_TaxType]
 ON [Sales].[SalesTaxRate] ([StateProvinceID], [TaxType])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTaxRate',
	@level2type = 'INDEX',
	@level2name = N'AK_SalesTaxRate_StateProvinceID_TaxType'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Tax rate lookup table.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTaxRate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for SalesTaxRate records.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTaxRate',
	@level2type = 'COLUMN',
	@level2name = N'SalesTaxRateID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'State, province, or country/region the sales tax applies to.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTaxRate',
	@level2type = 'COLUMN',
	@level2name = N'StateProvinceID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'1 = Tax applied to retail transactions, 2 = Tax applied to wholesale transactions, 3 = Tax applied to all sales (retail and wholesale) transactions.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTaxRate',
	@level2type = 'COLUMN',
	@level2name = N'TaxType'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Tax rate amount.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTaxRate',
	@level2type = 'COLUMN',
	@level2name = N'TaxRate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Tax rate description.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTaxRate',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTaxRate',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTaxRate',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesTaxRate',
	@level2type = 'INDEX',
	@level2name = N'PK_SalesTaxRate_SalesTaxRateID'
GO