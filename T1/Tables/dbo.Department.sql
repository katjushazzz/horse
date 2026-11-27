SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [dbo].[Department] (
	[DepartmentID] smallint IDENTITY(1, 1),
	[Name] [dbo].[Name] NOT NULL,
	[GroupName] [dbo].[Name] NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_Department_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_Department_DepartmentID] PRIMARY KEY([DepartmentID]) WITH (FILLFACTOR=100) ON [PRIMARY]
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_Department_Name]
 ON [dbo].[Department] ([Name])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Department',
	@level2type = 'INDEX',
	@level2name = N'AK_Department_Name'
GO
CREATE STATISTICS [_WA_Sys_00000004_656C112C]
ON [dbo].[Department] ([ModifiedDate])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Lookup table containing the departments within the Adventure Works Cycles company.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Department'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for Department records.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Department',
	@level2type = 'COLUMN',
	@level2name = N'DepartmentID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Name of the department.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Department',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Name of the group to which the department belongs.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Department',
	@level2type = 'COLUMN',
	@level2name = N'GroupName'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Department',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Department',
	@level2type = 'INDEX',
	@level2name = N'PK_Department_DepartmentID'
GO