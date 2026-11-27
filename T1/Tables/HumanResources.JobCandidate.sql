SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [HumanResources].[JobCandidate] (
	[JobCandidateID] int IDENTITY(1, 1),
	[BusinessEntityID] int,
	[Resume] xml ([HumanResources].[HRResumeSchemaCollection]),
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_JobCandidate_ModifiedDate] DEFAULT (getdate()),
	[Test] int,
	CONSTRAINT [PK_JobCandidate_JobCandidateID] PRIMARY KEY([JobCandidateID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_JobCandidate_Employee_BusinessEntityID] FOREIGN KEY ([BusinessEntityID])
		REFERENCES [HumanResources].[Employee] ([BusinessEntityID])
	
) ON [PRIMARY]
 TEXTIMAGE_ON [PRIMARY]
CREATE INDEX [IX_JobCandidate_BusinessEntityID]
 ON [HumanResources].[JobCandidate] ([BusinessEntityID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'JobCandidate',
	@level2type = 'INDEX',
	@level2name = N'IX_JobCandidate_BusinessEntityID'
GO
CREATE FULLTEXT INDEX ON [HumanResources].[JobCandidate]
	([Resume] LANGUAGE English)
	KEY INDEX [PK_JobCandidate_JobCandidateID] ON ([AW2016FullTextCatalog], FILEGROUP [PRIMARY]) WITH (CHANGE_TRACKING = AUTO, STOPLIST = SYSTEM)
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Résumés submitted to Human Resources by job applicants.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'JobCandidate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for JobCandidate records.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'JobCandidate',
	@level2type = 'COLUMN',
	@level2name = N'JobCandidateID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Employee identification number if applicant was hired. Foreign key to Employee.BusinessEntityID.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'JobCandidate',
	@level2type = 'COLUMN',
	@level2name = N'BusinessEntityID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Résumé in XML format.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'JobCandidate',
	@level2type = 'COLUMN',
	@level2name = N'Resume'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'JobCandidate',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'HumanResources',
	@level1type = 'TABLE',
	@level1name = N'JobCandidate',
	@level2type = 'INDEX',
	@level2name = N'PK_JobCandidate_JobCandidateID'
GO