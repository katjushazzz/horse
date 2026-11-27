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
GO
EXECUTE [sp_addextendedproperty]
	@name = N'microsoft_database_tools_support',
	@value = N'<Hide? , sysname, 1>',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'ApexSQL_SourceControl_DatabaseLog'
GO