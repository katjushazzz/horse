--comment
SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE [dbo].[DatabaseLog1]
(
	[DatabaseLogID] int IDENTITY(1, 1) NOT NULL,
	[PostTime] datetime NOT NULL,
	[DatabaseUser] sysname COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Event] sysname COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Schema] sysname COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[Object] sysname COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[TSQL] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[XmlEvent] xml NOT NULL
) ON [PRIMARY];
