SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Person].[ContactType] (
	[ContactTypeID] int IDENTITY(1, 1),
	[Name] [dbo].[Name] NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_ContactType_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_ContactType_ContactTypeID] PRIMARY KEY([ContactTypeID]) WITH (FILLFACTOR=100) ON [PRIMARY]
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_ContactType_Name]
 ON [Person].[ContactType] ([Name])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'ContactType',
	@level2type = 'INDEX',
	@level2name = N'AK_ContactType_Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Lookup table containing the types of business entity contacts.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'ContactType'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for ContactType records.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'ContactType',
	@level2type = 'COLUMN',
	@level2name = N'ContactTypeID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Contact type description.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'ContactType',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'ContactType',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'ContactType',
	@level2type = 'INDEX',
	@level2name = N'PK_ContactType_ContactTypeID'
GO