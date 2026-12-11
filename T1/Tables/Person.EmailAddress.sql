SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Person].[EmailAddress] (
	[BusinessEntityID] int NOT NULL,
	[EmailAddressID] int IDENTITY(1, 1),
	[EmailAddress] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_EmailAddress_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_EmailAddress_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_EmailAddress_BusinessEntityID_EmailAddressID] PRIMARY KEY([BusinessEntityID], [EmailAddressID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_EmailAddress_Person_BusinessEntityID] FOREIGN KEY ([BusinessEntityID])
		REFERENCES [Person].[Person] ([BusinessEntityID])
	
) ON [PRIMARY]
CREATE INDEX [IX_EmailAddress_EmailAddress]
 ON [Person].[EmailAddress] ([EmailAddress])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'EmailAddress',
	@level2type = 'INDEX',
	@level2name = N'IX_EmailAddress_EmailAddress'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Where to send a person email.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'EmailAddress'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Person associated with this email address.  Foreign key to Person.BusinessEntityID',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'EmailAddress',
	@level2type = 'COLUMN',
	@level2name = N'BusinessEntityID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. ID of this email address.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'EmailAddress',
	@level2type = 'COLUMN',
	@level2name = N'EmailAddressID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'E-mail address for the person.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'EmailAddress',
	@level2type = 'COLUMN',
	@level2name = N'EmailAddress'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'EmailAddress',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'EmailAddress',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'EmailAddress',
	@level2type = 'INDEX',
	@level2name = N'PK_EmailAddress_BusinessEntityID_EmailAddressID'
GO