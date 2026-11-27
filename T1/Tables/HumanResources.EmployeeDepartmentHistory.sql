SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [HumanResources].[EmployeeDepartmentHistory] (
	[BusinessEntityID] int NOT NULL,
	[DepartmentID] smallint NOT NULL,
	[ShiftID] tinyint NOT NULL,
	[StartDate] date NOT NULL,
	[EndDate] date,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_EmployeeDepartmentHistory_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_EmployeeDepartmentHistory_BusinessEntityID_StartDate_DepartmentID] PRIMARY KEY([BusinessEntityID], [StartDate], [DepartmentID], [ShiftID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_EmployeeDepartmentHistory_Department_DepartmentID] FOREIGN KEY ([DepartmentID])
		REFERENCES [dbo].[Department] ([DepartmentID])
	,
	CONSTRAINT [FK_EmployeeDepartmentHistory_Employee_BusinessEntityID] FOREIGN KEY ([BusinessEntityID])
		REFERENCES [HumanResources].[Employee] ([BusinessEntityID])
	,
	CONSTRAINT [FK_EmployeeDepartmentHistory_Shift_ShiftID] FOREIGN KEY ([ShiftID])
		REFERENCES [dbo].[Shift] ([ShiftID])
	,
	CONSTRAINT [CK_EmployeeDepartmentHistory_EndDate] CHECK (([EndDate]>=[StartDate] OR [EndDate] IS NULL))
) ON [PRIMARY]
CREATE INDEX [IX_EmployeeDepartmentHistory_DepartmentID]
 ON [HumanResources].[EmployeeDepartmentHistory] ([DepartmentID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeeDepartmentHistory',
	@level2type = 'INDEX',
	@level2name = N'IX_EmployeeDepartmentHistory_DepartmentID'
GO
CREATE INDEX [IX_EmployeeDepartmentHistory_ShiftID]
 ON [HumanResources].[EmployeeDepartmentHistory] ([ShiftID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeeDepartmentHistory',
	@level2type = 'INDEX',
	@level2name = N'IX_EmployeeDepartmentHistory_ShiftID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Employee department transfers.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeeDepartmentHistory'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Employee identification number. Foreign key to Employee.BusinessEntityID.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeeDepartmentHistory',
	@level2type = 'COLUMN',
	@level2name = N'BusinessEntityID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Department in which the employee worked including currently. Foreign key to Department.DepartmentID.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeeDepartmentHistory',
	@level2type = 'COLUMN',
	@level2name = N'DepartmentID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Identifies which 8-hour shift the employee works. Foreign key to Shift.Shift.ID.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeeDepartmentHistory',
	@level2type = 'COLUMN',
	@level2name = N'ShiftID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date the employee started work in the department.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeeDepartmentHistory',
	@level2type = 'COLUMN',
	@level2name = N'StartDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date the employee left the department. NULL = Current department.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeeDepartmentHistory',
	@level2type = 'COLUMN',
	@level2name = N'EndDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeeDepartmentHistory',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeeDepartmentHistory',
	@level2type = 'INDEX',
	@level2name = N'PK_EmployeeDepartmentHistory_BusinessEntityID_StartDate_DepartmentID'
GO