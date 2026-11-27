SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Person].[PhoneNumberType] (
	[PhoneNumberTypeID] int IDENTITY(1, 1),
	[Name] [dbo].[Name] NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_PhoneNumberType_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_PhoneNumberType_PhoneNumberTypeID] PRIMARY KEY([PhoneNumberTypeID]) WITH (FILLFACTOR=100) ON [PRIMARY]
) ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Type of phone number of a person.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'PhoneNumberType'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for telephone number type records.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'PhoneNumberType',
	@level2type = 'COLUMN',
	@level2name = N'PhoneNumberTypeID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Name of the telephone number type',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'PhoneNumberType',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'PhoneNumberType',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'TABLE',
	@level1name = N'PhoneNumberType',
	@level2type = 'INDEX',
	@level2name = N'PK_PhoneNumberType_PhoneNumberTypeID'
GO