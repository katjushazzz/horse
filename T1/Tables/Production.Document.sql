SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[Document] (
	[DocumentNode] hierarchyid NOT NULL,
	[DocumentLevel] AS ([DocumentNode].[GetLevel]()),
	[Title] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Owner] int NOT NULL,
	[FolderFlag] bit NOT NULL CONSTRAINT [DF_Document_FolderFlag] DEFAULT ((0)),
	[FileName] nvarchar(400) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[FileExtension] nvarchar(8) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Revision] nchar(5) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[ChangeNumber] int NOT NULL CONSTRAINT [DF_Document_ChangeNumber] DEFAULT ((0)),
	[Status] tinyint NOT NULL,
	[DocumentSummary] nvarchar(max) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[Document] varbinary(max),
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_Document_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_Document_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_Document_DocumentNode] PRIMARY KEY([DocumentNode]) WITH (FILLFACTOR=100) ON [PRIMARY],
	UNIQUE([rowguid]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_Document_Employee_Owner] FOREIGN KEY ([Owner])
		REFERENCES [HumanResources].[Employee] ([BusinessEntityID])
	,
	CONSTRAINT [CK_Document_Status] CHECK (([Status]>=(1) AND [Status]<=(3)))
) ON [PRIMARY]
 TEXTIMAGE_ON [PRIMARY]
CREATE UNIQUE INDEX [AK_Document_DocumentLevel_DocumentNode]
 ON [Production].[Document] ([DocumentLevel], [DocumentNode])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'INDEX',
	@level2name = N'AK_Document_DocumentLevel_DocumentNode'
GO
CREATE UNIQUE INDEX [AK_Document_rowguid]
 ON [Production].[Document] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support FileStream.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'INDEX',
	@level2name = N'AK_Document_rowguid'
GO
CREATE INDEX [IX_Document_FileName_Revision]
 ON [Production].[Document] ([FileName], [Revision])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'INDEX',
	@level2name = N'IX_Document_FileName_Revision'
GO
CREATE FULLTEXT INDEX ON [Production].[Document]
	([DocumentSummary] LANGUAGE English,
	[Document] LANGUAGE English)
	KEY INDEX [PK_Document_DocumentNode] ON ([AW2016FullTextCatalog], FILEGROUP [PRIMARY]) WITH (CHANGE_TRACKING = AUTO, STOPLIST = SYSTEM)
CREATE STATISTICS [_WA_Sys_00000004_6754599E]
ON [Production].[Document] ([Owner])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product maintenance documents.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for Document records.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'COLUMN',
	@level2name = N'DocumentNode'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Depth in the document hierarchy.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'COLUMN',
	@level2name = N'DocumentLevel'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Title of the document.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'COLUMN',
	@level2name = N'Title'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Employee who controls the document.  Foreign key to Employee.BusinessEntityID',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'COLUMN',
	@level2name = N'Owner'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'0 = This is a folder, 1 = This is a document.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'COLUMN',
	@level2name = N'FolderFlag'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'File name of the document',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'COLUMN',
	@level2name = N'FileName'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'File extension indicating the document type. For example, .doc or .txt.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'COLUMN',
	@level2name = N'FileExtension'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Revision number of the document. ',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'COLUMN',
	@level2name = N'Revision'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Engineering change approval number.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'COLUMN',
	@level2name = N'ChangeNumber'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'1 = Pending approval, 2 = Approved, 3 = Obsolete',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'COLUMN',
	@level2name = N'Status'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Document abstract.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'COLUMN',
	@level2name = N'DocumentSummary'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Complete document.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'COLUMN',
	@level2name = N'Document'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Required for FileStream.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Document',
	@level2type = 'INDEX',
	@level2name = N'PK_Document_DocumentNode'
GO