SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[Store] (
	[BusinessEntityID] int NOT NULL,
	[Name] [dbo].[Name] NOT NULL,
	[SalesPersonID] int,
	[Demographics] xml ([Sales].[StoreSurveySchemaCollection]),
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_Store_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_Store_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_Store_BusinessEntityID] PRIMARY KEY([BusinessEntityID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_Store_BusinessEntity_BusinessEntityID] FOREIGN KEY ([BusinessEntityID])
		REFERENCES [Person].[BusinessEntity] ([BusinessEntityID])
	,
	CONSTRAINT [FK_Store_SalesPerson_SalesPersonID] FOREIGN KEY ([SalesPersonID])
		REFERENCES [Sales].[SalesPerson] ([BusinessEntityID])
	
) ON [PRIMARY]
 TEXTIMAGE_ON [PRIMARY]
CREATE UNIQUE INDEX [AK_Store_rowguid]
 ON [Sales].[Store] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Store',
	@level2type = 'INDEX',
	@level2name = N'AK_Store_rowguid'
GO
CREATE INDEX [IX_Store_SalesPersonID]
 ON [Sales].[Store] ([SalesPersonID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Store',
	@level2type = 'INDEX',
	@level2name = N'IX_Store_SalesPersonID'
GO
CREATE PRIMARY XML INDEX [PXML_Store_Demographics]
ON [Sales].[Store] ([Demographics])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary XML index.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Store',
	@level2type = 'INDEX',
	@level2name = N'PXML_Store_Demographics'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Customers (resellers) of Adventure Works products.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Store'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to Customer.BusinessEntityID.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Store',
	@level2type = 'COLUMN',
	@level2name = N'BusinessEntityID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Name of the store.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Store',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ID of the sales person assigned to the customer. Foreign key to SalesPerson.BusinessEntityID.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Store',
	@level2type = 'COLUMN',
	@level2name = N'SalesPersonID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Demographic informationg about the store such as the number of employees, annual sales and store type.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Store',
	@level2type = 'COLUMN',
	@level2name = N'Demographics'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Store',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Store',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'Store',
	@level2type = 'INDEX',
	@level2name = N'PK_Store_BusinessEntityID'
GO