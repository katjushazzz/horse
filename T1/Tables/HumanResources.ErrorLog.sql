SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [HumanResources].[ErrorLog] (
	[ErrorLogID] int IDENTITY(1, 1),
	[ErrorTime] datetime NOT NULL CONSTRAINT [DF_ErrorLog_ErrorTime] DEFAULT (getdate()),
	[UserName] sysname NOT NULL,
	[ErrorNumber] int NOT NULL,
	[ErrorSeverity] int,
	[ErrorState] int,
	[ErrorProcedure] nvarchar(126) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[ErrorLine] int,
	[ErrorMessage] nvarchar(4000) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	CONSTRAINT [PK_ErrorLog_ErrorLogID] PRIMARY KEY([ErrorLogID]) WITH (FILLFACTOR=100) ON [PRIMARY]
) ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Audit table tracking errors in the the AdventureWorks database that are caught by the CATCH block of a TRY...CATCH construct. Data is inserted by stored procedure dbo.uspLogError when it is executed from inside the CATCH block of a TRY...CATCH construct.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'ErrorLog'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for ErrorLog records.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'ErrorLog',
	@level2type = 'COLUMN',
	@level2name = N'ErrorLogID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The date and time at which the error occurred.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'ErrorLog',
	@level2type = 'COLUMN',
	@level2name = N'ErrorTime'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The user who executed the batch in which the error occurred.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'ErrorLog',
	@level2type = 'COLUMN',
	@level2name = N'UserName'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The error number of the error that occurred.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'ErrorLog',
	@level2type = 'COLUMN',
	@level2name = N'ErrorNumber'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The severity of the error that occurred.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'ErrorLog',
	@level2type = 'COLUMN',
	@level2name = N'ErrorSeverity'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The state number of the error that occurred.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'ErrorLog',
	@level2type = 'COLUMN',
	@level2name = N'ErrorState'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The name of the stored procedure or trigger where the error occurred.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'ErrorLog',
	@level2type = 'COLUMN',
	@level2name = N'ErrorProcedure'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The line number at which the error occurred.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'ErrorLog',
	@level2type = 'COLUMN',
	@level2name = N'ErrorLine'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The message text of the error that occurred.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'ErrorLog',
	@level2type = 'COLUMN',
	@level2name = N'ErrorMessage'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'ErrorLog',
	@level2type = 'INDEX',
	@level2name = N'PK_ErrorLog_ErrorLogID'
GO