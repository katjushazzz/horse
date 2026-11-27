SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [dbo].[Shift] (
	[ShiftID] tinyint IDENTITY(1, 1),
	[Name] [dbo].[Name] NOT NULL,
	[StartTime] time(7) NOT NULL,
	[EndTime] time(7) NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_Shift_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_Shift_ShiftID] PRIMARY KEY([ShiftID]) WITH (FILLFACTOR=100) ON [PRIMARY]
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_Shift_Name]
 ON [dbo].[Shift] ([Name])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Shift',
	@level2type = 'INDEX',
	@level2name = N'AK_Shift_Name'
GO
CREATE UNIQUE INDEX [AK_Shift_StartTime_EndTime]
 ON [dbo].[Shift] ([StartTime], [EndTime])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Shift',
	@level2type = 'INDEX',
	@level2name = N'AK_Shift_StartTime_EndTime'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Work shift lookup table.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Shift'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for Shift records.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Shift',
	@level2type = 'COLUMN',
	@level2name = N'ShiftID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Shift description.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Shift',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Shift start time.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Shift',
	@level2type = 'COLUMN',
	@level2name = N'StartTime'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Shift end time.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Shift',
	@level2type = 'COLUMN',
	@level2name = N'EndTime'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Shift',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'dbo',
	@level1type = 'TABLE',
	@level1name = N'Shift',
	@level2type = 'INDEX',
	@level2name = N'PK_Shift_ShiftID'
GO