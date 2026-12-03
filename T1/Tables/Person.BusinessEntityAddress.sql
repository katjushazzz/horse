SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Person].[BusinessEntityAddress] (
	[BusinessEntityID] int NOT NULL,
	[AddressID] int NOT NULL,
	[AddressTypeID] int NOT NULL,
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_BusinessEntityAddress_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_BusinessEntityAddress_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_BusinessEntityAddress_BusinessEntityID_AddressID_AddressTypeID] PRIMARY KEY([BusinessEntityID], [AddressID], [AddressTypeID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_BusinessEntityAddress_Address_AddressID] FOREIGN KEY ([AddressID])
		REFERENCES [Person].[Address] ([AddressID])
	,
	CONSTRAINT [FK_BusinessEntityAddress_AddressType_AddressTypeID] FOREIGN KEY ([AddressTypeID])
		REFERENCES [Person].[AddressType] ([AddressTypeID])
	,
	CONSTRAINT [FK_BusinessEntityAddress_BusinessEntity_BusinessEntityID] FOREIGN KEY ([BusinessEntityID])
		REFERENCES [Person].[BusinessEntity] ([BusinessEntityID])
	
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_BusinessEntityAddress_rowguid]
 ON [Person].[BusinessEntityAddress] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityAddress',
	@level2type = 'INDEX',
	@level2name = N'AK_BusinessEntityAddress_rowguid'
GO
CREATE INDEX [IX_BusinessEntityAddress_AddressID]
 ON [Person].[BusinessEntityAddress] ([AddressID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityAddress',
	@level2type = 'INDEX',
	@level2name = N'IX_BusinessEntityAddress_AddressID'
GO
CREATE INDEX [IX_BusinessEntityAddress_AddressTypeID]
 ON [Person].[BusinessEntityAddress] ([AddressTypeID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityAddress',
	@level2type = 'INDEX',
	@level2name = N'IX_BusinessEntityAddress_AddressTypeID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Cross-reference table mapping customers, vendors, and employees to their addresses.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityAddress'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to BusinessEntity.BusinessEntityID.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityAddress',
	@level2type = 'COLUMN',
	@level2name = N'BusinessEntityID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to Address.AddressID.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityAddress',
	@level2type = 'COLUMN',
	@level2name = N'AddressID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to AddressType.AddressTypeID.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityAddress',
	@level2type = 'COLUMN',
	@level2name = N'AddressTypeID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityAddress',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityAddress',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityAddress',
	@level2type = 'INDEX',
	@level2name = N'PK_BusinessEntityAddress_BusinessEntityID_AddressID_AddressTypeID'
GO