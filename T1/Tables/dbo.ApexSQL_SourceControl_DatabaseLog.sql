SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE [dbo].[ApexSQL_SourceControl_DatabaseLog]
(
	[ID] int IDENTITY(1, 1) NOT NULL,
	[ObjectID] int NULL,
	[PostTime] datetime NULL,
	[DatabaseUser] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[Event] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[SchemaName] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[DatabaseName] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[ObjectName] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[ObjectType] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[NewObjectName] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[ParentObjectName] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[ParentObjectType] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[TSQL] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[XmlEvent] xml NULL,
	CONSTRAINT [PK_ApexSQL_SourceControl_DatabaseLog] PRIMARY KEY ([ID])
) ON [PRIMARY];
GO

EXEC sys.sp_addextendedproperty @name = N'microsoft_database_tools_support', @value = N'<Hide? , sysname, 1>', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'TABLE', @level1name = N'ApexSQL_SourceControl_DatabaseLog';
GO
