SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Person].[PersonPhone] (
	[BusinessEntityID] int NOT NULL,
	[PhoneNumber] [dbo].[Phone] NOT NULL,
	[PhoneNumberTypeID] int NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_PersonPhone_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_PersonPhone_BusinessEntityID_PhoneNumber_PhoneNumberTypeID] PRIMARY KEY([BusinessEntityID], [PhoneNumber], [PhoneNumberTypeID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_PersonPhone_Person_BusinessEntityID] FOREIGN KEY ([BusinessEntityID])
		REFERENCES [Person].[Person] ([BusinessEntityID])
	,
	CONSTRAINT [FK_PersonPhone_PhoneNumberType_PhoneNumberTypeID] FOREIGN KEY ([PhoneNumberTypeID])
		REFERENCES [Person].[PhoneNumberType] ([PhoneNumberTypeID])
	
) ON [PRIMARY]
CREATE INDEX [IX_PersonPhone_PhoneNumber]
 ON [Person].[PersonPhone] ([PhoneNumber])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'PersonPhone',
	@level2type = 'INDEX',
	@level2name = N'IX_PersonPhone_PhoneNumber'
GO
CREATE STATISTICS [_WA_Sys_00000003_18EBB532]
ON [Person].[PersonPhone] ([PhoneNumberTypeID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Telephone number and type of a person.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'PersonPhone'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Business entity identification number. Foreign key to Person.BusinessEntityID.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'PersonPhone',
	@level2type = 'COLUMN',
	@level2name = N'BusinessEntityID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Telephone number identification number.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'PersonPhone',
	@level2type = 'COLUMN',
	@level2name = N'PhoneNumber'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Kind of phone number. Foreign key to PhoneNumberType.PhoneNumberTypeID.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'PersonPhone',
	@level2type = 'COLUMN',
	@level2name = N'PhoneNumberTypeID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'PersonPhone',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'PersonPhone',
	@level2type = 'INDEX',
	@level2name = N'PK_PersonPhone_BusinessEntityID_PhoneNumber_PhoneNumberTypeID'
GO