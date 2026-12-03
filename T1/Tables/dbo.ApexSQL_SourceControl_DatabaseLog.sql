SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [dbo].[ApexSQL_SourceControl_DatabaseLog] (
	[ID] int IDENTITY(1, 1),
	[ObjectID] int,
	[PostTime] datetime,
	[DatabaseUser] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[Event] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[SchemaName] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[DatabaseName] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[ObjectName] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[ObjectType] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[NewObjectName] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[ParentObjectName] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[ParentObjectType] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[TSQL] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[XmlEvent] xml,
	CONSTRAINT [PK_ApexSQL_SourceControl_DatabaseLog] PRIMARY KEY([ID]) WITH (FILLFACTOR=100) ON [PRIMARY]
) ON [PRIMARY]
 TEXTIMAGE_ON [PRIMARY]
CREATE STATISTICS [_WA_Sys_00000006_7A521F79]
ON [dbo].[ApexSQL_SourceControl_DatabaseLog] ([SchemaName])
CREATE STATISTICS [_WA_Sys_00000008_7A521F79]
ON [dbo].[ApexSQL_SourceControl_DatabaseLog] ([ObjectName])
CREATE STATISTICS [_WA_Sys_00000009_7A521F79]
ON [dbo].[ApexSQL_SourceControl_DatabaseLog] ([ObjectType])
CREATE STATISTICS [_WA_Sys_0000000A_7A521F79]
ON [dbo].[ApexSQL_SourceControl_DatabaseLog] ([NewObjectName])
CREATE STATISTICS [_WA_Sys_0000000B_7A521F79]
ON [dbo].[ApexSQL_SourceControl_DatabaseLog] ([ParentObjectName])
CREATE STATISTICS [_WA_Sys_0000000C_7A521F79]
ON [dbo].[ApexSQL_SourceControl_DatabaseLog] ([ParentObjectType])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'microsoft_database_tools_support',
	@value = N'<Hide? , sysname, 1>',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'ApexSQL_SourceControl_DatabaseLog'
GO