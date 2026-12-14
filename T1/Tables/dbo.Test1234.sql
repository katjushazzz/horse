SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE [dbo].[Test1234]
(
	[employee_id] int NOT NULL,
	[name] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	[manager_id] int NULL,
	CONSTRAINT [PK__Test1234__C52E0BA8C8A2CA40] PRIMARY KEY ([employee_id]),
	CONSTRAINT [FK_Manager] FOREIGN KEY ([manager_id]) REFERENCES [dbo].[Test1234] ([employee_id])
) ON [PRIMARY];
