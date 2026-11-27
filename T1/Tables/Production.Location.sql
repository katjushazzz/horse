SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[Location] (
	[LocationID] smallint IDENTITY(1, 1),
	[Name] [dbo].[Name] NOT NULL,
	[CostRate] smallmoney NOT NULL CONSTRAINT [DF_Location_CostRate] DEFAULT ((0.00)),
	[Availability] decimal(8, 2) NOT NULL CONSTRAINT [DF_Location_Availability] DEFAULT ((0.00)),
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_Location_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_Location_LocationID] PRIMARY KEY([LocationID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [CK_Location_Availability] CHECK (([Availability]>=(0.00))),
	CONSTRAINT [CK_Location_CostRate] CHECK (([CostRate]>=(0.00)))
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_Location_Name]
 ON [Production].[Location] ([Name])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Location',
	@level2type = 'INDEX',
	@level2name = N'AK_Location_Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product inventory and manufacturing locations.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Location'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for Location records.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Location',
	@level2type = 'COLUMN',
	@level2name = N'LocationID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Location description.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Location',
	@level2type = 'COLUMN',
	@level2name = N'Name'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Standard hourly cost of the manufacturing location.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Location',
	@level2type = 'COLUMN',
	@level2name = N'CostRate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Work capacity (in hours) of the manufacturing location.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Location',
	@level2type = 'COLUMN',
	@level2name = N'Availability'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Location',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'Location',
	@level2type = 'INDEX',
	@level2name = N'PK_Location_LocationID'
GO