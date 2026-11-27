SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Person].[Password] (
	[BusinessEntityID] int NOT NULL,
	[PasswordHash] varchar(128) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[PasswordSalt] varchar(10) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_Password_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_Password_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_Password_BusinessEntityID] PRIMARY KEY([BusinessEntityID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_Password_Person_BusinessEntityID] FOREIGN KEY ([BusinessEntityID])
		REFERENCES [Person].[Person] ([BusinessEntityID])
	
) ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'One way hashed authentication information',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'Password'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Password for the e-mail account.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'Password',
	@level2type = 'COLUMN',
	@level2name = N'PasswordHash'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Random value concatenated with the password string before the password is hashed.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'Password',
	@level2type = 'COLUMN',
	@level2name = N'PasswordSalt'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'Password',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'Password',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'Password',
	@level2type = 'INDEX',
	@level2name = N'PK_Password_BusinessEntityID'
GO