SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Purchasing].[ShipMethod] (
	[ShipMethodID] int IDENTITY(1, 1),
	[Name] [dbo].[Name] NOT NULL,
	[ShipBase] money NOT NULL CONSTRAINT [DF_ShipMethod_ShipBase] DEFAULT ((0.00)),
	[ShipRate] money NOT NULL CONSTRAINT [DF_ShipMethod_ShipRate] DEFAULT ((0.00)),
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_ShipMethod_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_ShipMethod_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_ShipMethod_ShipMethodID] PRIMARY KEY([ShipMethodID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [CK_ShipMethod_ShipBase] CHECK (([ShipBase]>(0.00))),
	CONSTRAINT [CK_ShipMethod_ShipRate] CHECK (([ShipRate]>(0.00)))
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_ShipMethod_Name]
 ON [Purchasing].[ShipMethod] ([Name])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ShipMethod',
	@level2type = 'INDEX',
	@level2name = N'AK_ShipMethod_Name'
GO
CREATE UNIQUE INDEX [AK_ShipMethod_rowguid]
 ON [Purchasing].[ShipMethod] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ShipMethod',
	@level2type = 'INDEX',
	@level2name = N'AK_ShipMethod_rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Shipping company lookup table.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ShipMethod'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for ShipMethod records.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ShipMethod',
	@level2type = 'COLUMN',
	@level2name = N'ShipMethodID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Shipping company name.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ShipMethod',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Minimum shipping charge.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ShipMethod',
	@level2type = 'COLUMN',
	@level2name = N'ShipBase'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Shipping charge per pound.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ShipMethod',
	@level2type = 'COLUMN',
	@level2name = N'ShipRate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ShipMethod',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ShipMethod',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Purchasing',
	@level1type = 'TABLE',
	@level1name = N'ShipMethod',
	@level2type = 'INDEX',
	@level2name = N'PK_ShipMethod_ShipMethodID'
GO