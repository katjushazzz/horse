SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Person].[AddressType] (
	[AddressTypeID] int IDENTITY(1, 1),
	[Name] [dbo].[Name] NOT NULL,
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_AddressType_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_AddressType_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_AddressType_AddressTypeID] PRIMARY KEY([AddressTypeID]) WITH (FILLFACTOR=100) ON [PRIMARY]
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_AddressType_Name]
 ON [Person].[AddressType] ([Name])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'AddressType',
	@level2type = 'INDEX',
	@level2name = N'AK_AddressType_Name'
GO
CREATE UNIQUE INDEX [AK_AddressType_rowguid]
 ON [Person].[AddressType] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'AddressType',
	@level2type = 'INDEX',
	@level2name = N'AK_AddressType_rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Types of addresses stored in the Address table. ',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'AddressType'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for AddressType records.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'AddressType',
	@level2type = 'COLUMN',
	@level2name = N'AddressTypeID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Address type description. For example, Billing, Home, or Shipping.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'AddressType',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'AddressType',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'AddressType',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'AddressType',
	@level2type = 'INDEX',
	@level2name = N'PK_AddressType_AddressTypeID'
GO