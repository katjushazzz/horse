SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [HumanResources].[EmployeePayHistory] (
	[BusinessEntityID] int NOT NULL,
	[RateChangeDate] datetime NOT NULL,
	[Rate] money NOT NULL,
	[PayFrequency] tinyint NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_EmployeePayHistory_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_EmployeePayHistory_BusinessEntityID_RateChangeDate] PRIMARY KEY([BusinessEntityID], [RateChangeDate]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_EmployeePayHistory_Employee_BusinessEntityID] FOREIGN KEY ([BusinessEntityID])
		REFERENCES [HumanResources].[Employee] ([BusinessEntityID])
	,
	CONSTRAINT [CK_EmployeePayHistory_PayFrequency] CHECK (([PayFrequency]=(2) OR [PayFrequency]=(1))),
	CONSTRAINT [CK_EmployeePayHistory_Rate] CHECK (([Rate]>=(6.50) AND [Rate]<=(200.00)))
) ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Employee pay history.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeePayHistory'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Employee identification number. Foreign key to Employee.BusinessEntityID.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeePayHistory',
	@level2type = 'COLUMN',
	@level2name = N'BusinessEntityID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date the change in pay is effective',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeePayHistory',
	@level2type = 'COLUMN',
	@level2name = N'RateChangeDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Salary hourly rate.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeePayHistory',
	@level2type = 'COLUMN',
	@level2name = N'Rate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'1 = Salary received monthly, 2 = Salary received biweekly',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeePayHistory',
	@level2type = 'COLUMN',
	@level2name = N'PayFrequency'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeePayHistory',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'EmployeePayHistory',
	@level2type = 'INDEX',
	@level2name = N'PK_EmployeePayHistory_BusinessEntityID_RateChangeDate'
GO