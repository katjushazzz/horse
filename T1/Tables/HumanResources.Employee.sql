SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [HumanResources].[Employee] (
	[BusinessEntityID] int NOT NULL,
	[NationalIDNumber] nvarchar(15) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[LoginID] nvarchar(256) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[OrganizationNode] hierarchyid,
	[OrganizationLevel] AS ([OrganizationNode].[GetLevel]()),
	[JobTitle] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[BirthDate] date NOT NULL,
	[MaritalStatus] nchar(1) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Gender] nchar(1) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[HireDate] date NOT NULL,
	[SalariedFlag] [dbo].[Flag] NOT NULL CONSTRAINT [DF_Employee_SalariedFlag] DEFAULT ((1)),
	[VacationHours] smallint NOT NULL CONSTRAINT [DF_Employee_VacationHours] DEFAULT ((0)),
	[SickLeaveHours] smallint NOT NULL CONSTRAINT [DF_Employee_SickLeaveHours] DEFAULT ((0)),
	[CurrentFlag] [dbo].[Flag] NOT NULL CONSTRAINT [DF_Employee_CurrentFlag] DEFAULT ((1)),
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_Employee_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_Employee_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_Employee_BusinessEntityID] PRIMARY KEY([BusinessEntityID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_Employee_Person_BusinessEntityID] FOREIGN KEY ([BusinessEntityID])
		REFERENCES [Person].[Person] ([BusinessEntityID])
	,
	CONSTRAINT [CK_Employee_BirthDate] CHECK (([BirthDate]>='1930-01-01' AND [BirthDate]<=dateadd(year,(-18),getdate()))),
	CONSTRAINT [CK_Employee_Gender] CHECK ((upper([Gender])='F' OR upper([Gender])='M')),
	CONSTRAINT [CK_Employee_HireDate] CHECK (([HireDate]>='1996-07-01' AND [HireDate]<=dateadd(day,(1),getdate()))),
	CONSTRAINT [CK_Employee_MaritalStatus] CHECK ((upper([MaritalStatus])='S' OR upper([MaritalStatus])='M')),
	CONSTRAINT [CK_Employee_SickLeaveHours] CHECK (([SickLeaveHours]>=(0) AND [SickLeaveHours]<=(120))),
	CONSTRAINT [CK_Employee_VacationHours] CHECK (([VacationHours]>=(-40) AND [VacationHours]<=(240)))
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_Employee_LoginID]
 ON [HumanResources].[Employee] ([LoginID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'INDEX',
	@level2name = N'AK_Employee_LoginID'
GO
CREATE UNIQUE INDEX [AK_Employee_NationalIDNumber]
 ON [HumanResources].[Employee] ([NationalIDNumber])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'INDEX',
	@level2name = N'AK_Employee_NationalIDNumber'
GO
CREATE UNIQUE INDEX [AK_Employee_rowguid]
 ON [HumanResources].[Employee] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'INDEX',
	@level2name = N'AK_Employee_rowguid'
GO
CREATE INDEX [IX_Employee_OrganizationLevel_OrganizationNode]
 ON [HumanResources].[Employee] ([OrganizationLevel], [OrganizationNode])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'INDEX',
	@level2name = N'IX_Employee_OrganizationLevel_OrganizationNode'
GO
CREATE INDEX [IX_Employee_OrganizationNode]
 ON [HumanResources].[Employee] ([OrganizationNode])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'INDEX',
	@level2name = N'IX_Employee_OrganizationNode'
GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dEmployee] ON [HumanResources].[Employee] 
INSTEAD OF DELETE NOT FOR REPLICATION AS 
BEGIN
    DECLARE @Count int;

    SET @Count = @@ROWCOUNT;
    IF @Count = 0 
        RETURN;

    SET NOCOUNT ON;

    BEGIN
        RAISERROR
            (N'Employees cannot be deleted. They can only be marked as not current.', -- Message
            10, -- Severity.
            1); -- State.

        -- Rollback any active or uncommittable transactions
        IF @@TRANCOUNT > 0
        BEGIN
            ROLLBACK TRANSACTION;
        END
    END;
END;
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Employee information such as salary, department, and title.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for Employee records.  Foreign key to BusinessEntity.BusinessEntityID.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'BusinessEntityID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique national identification number such as a social security number.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'NationalIDNumber'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Network login.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'LoginID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Where the employee is located in corporate hierarchy.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'OrganizationNode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'The depth of the employee in the corporate hierarchy.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'OrganizationLevel'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Work title such as Buyer or Sales Representative.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'JobTitle'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date of birth.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'BirthDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'M = Married, S = Single',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'MaritalStatus'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'M = Male, F = Female',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'Gender'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Employee hired on this date.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'HireDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Job classification. 0 = Hourly, not exempt from collective bargaining. 1 = Salaried, exempt from collective bargaining.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'SalariedFlag'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Number of available vacation hours.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'VacationHours'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Number of available sick leave hours.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'SickLeaveHours'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'0 = Inactive, 1 = Active',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'CurrentFlag'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'Employee',
	@level2type = 'INDEX',
	@level2name = N'PK_Employee_BusinessEntityID'
GO