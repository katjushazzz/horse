SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [dbo].[Test1234] (
	[employee_id] int NOT NULL,
	[name] varchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[manager_id] int,
	PRIMARY KEY([employee_id]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_Manager] FOREIGN KEY ([manager_id])
		REFERENCES [dbo].[Test1234] ([employee_id])
	
) ON [PRIMARY]