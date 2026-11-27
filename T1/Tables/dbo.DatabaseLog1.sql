SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [dbo].[DatabaseLog1] (
	[DatabaseLogID] int IDENTITY(1, 1),
	[PostTime] datetime NOT NULL,
	[DatabaseUser] sysname NOT NULL,
	[Event] sysname NOT NULL,
	[Schema] sysname,
	[Object] sysname,
	[TSQL] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[XmlEvent] xml NOT NULL
) ON [PRIMARY]
 TEXTIMAGE_ON [PRIMARY]