SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Person].[BusinessEntityContact] (
	[BusinessEntityID] int NOT NULL,
	[PersonID] int NOT NULL,
	[ContactTypeID] int NOT NULL,
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_BusinessEntityContact_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_BusinessEntityContact_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_BusinessEntityContact_BusinessEntityID_PersonID_ContactTypeID] PRIMARY KEY([BusinessEntityID], [PersonID], [ContactTypeID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_BusinessEntityContact_BusinessEntity_BusinessEntityID] FOREIGN KEY ([BusinessEntityID])
		REFERENCES [Person].[BusinessEntity] ([BusinessEntityID])
	,
	CONSTRAINT [FK_BusinessEntityContact_ContactType_ContactTypeID] FOREIGN KEY ([ContactTypeID])
		REFERENCES [Person].[ContactType] ([ContactTypeID])
	,
	CONSTRAINT [FK_BusinessEntityContact_Person_PersonID] FOREIGN KEY ([PersonID])
		REFERENCES [Person].[Person] ([BusinessEntityID])
	
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_BusinessEntityContact_rowguid]
 ON [Person].[BusinessEntityContact] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityContact',
	@level2type = 'INDEX',
	@level2name = N'AK_BusinessEntityContact_rowguid'
GO
CREATE INDEX [IX_BusinessEntityContact_ContactTypeID]
 ON [Person].[BusinessEntityContact] ([ContactTypeID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityContact',
	@level2type = 'INDEX',
	@level2name = N'IX_BusinessEntityContact_ContactTypeID'
GO
CREATE INDEX [IX_BusinessEntityContact_PersonID]
 ON [Person].[BusinessEntityContact] ([PersonID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityContact',
	@level2type = 'INDEX',
	@level2name = N'IX_BusinessEntityContact_PersonID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Cross-reference table mapping stores, vendors, and employees to people',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityContact'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to BusinessEntity.BusinessEntityID.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityContact',
	@level2type = 'COLUMN',
	@level2name = N'BusinessEntityID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to Person.BusinessEntityID.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityContact',
	@level2type = 'COLUMN',
	@level2name = N'PersonID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key.  Foreign key to ContactType.ContactTypeID.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityContact',
	@level2type = 'COLUMN',
	@level2name = N'ContactTypeID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityContact',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityContact',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'BusinessEntityContact',
	@level2type = 'INDEX',
	@level2name = N'PK_BusinessEntityContact_BusinessEntityID_PersonID_ContactTypeID'
GO