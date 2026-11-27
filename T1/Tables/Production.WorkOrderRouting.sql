SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[WorkOrderRouting] (
	[WorkOrderID] int NOT NULL,
	[ProductID] int NOT NULL,
	[OperationSequence] smallint NOT NULL,
	[LocationID] smallint NOT NULL,
	[ScheduledStartDate] datetime NOT NULL,
	[ScheduledEndDate] datetime NOT NULL,
	[ActualStartDate] datetime,
	[ActualEndDate] datetime,
	[ActualResourceHrs] decimal(9, 4),
	[PlannedCost] money NOT NULL,
	[ActualCost] money,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_WorkOrderRouting_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_WorkOrderRouting_WorkOrderID_ProductID_OperationSequence] PRIMARY KEY([WorkOrderID], [ProductID], [OperationSequence]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_WorkOrderRouting_Location_LocationID] FOREIGN KEY ([LocationID])
		REFERENCES [Production].[Location] ([LocationID])
	,
	CONSTRAINT [FK_WorkOrderRouting_WorkOrder_WorkOrderID] FOREIGN KEY ([WorkOrderID])
		REFERENCES [Production].[WorkOrder] ([WorkOrderID])
	,
	CONSTRAINT [CK_WorkOrderRouting_ActualCost] CHECK (([ActualCost]>(0.00))),
	CONSTRAINT [CK_WorkOrderRouting_ActualEndDate] CHECK (([ActualEndDate]>=[ActualStartDate] OR [ActualEndDate] IS NULL OR [ActualStartDate] IS NULL)),
	CONSTRAINT [CK_WorkOrderRouting_ActualResourceHrs] CHECK (([ActualResourceHrs]>=(0.0000))),
	CONSTRAINT [CK_WorkOrderRouting_PlannedCost] CHECK (([PlannedCost]>(0.00))),
	CONSTRAINT [CK_WorkOrderRouting_ScheduledEndDate] CHECK (([ScheduledEndDate]>=[ScheduledStartDate]))
) ON [PRIMARY]
CREATE INDEX [IX_WorkOrderRouting_ProductID]
 ON [Production].[WorkOrderRouting] ([ProductID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting',
	@level2type = 'INDEX',
	@level2name = N'IX_WorkOrderRouting_ProductID'
GO
CREATE STATISTICS [_WA_Sys_00000004_5E54FF49]
ON [Production].[WorkOrderRouting] ([LocationID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Work order details.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to WorkOrder.WorkOrderID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting',
	@level2type = 'COLUMN',
	@level2name = N'WorkOrderID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to Product.ProductID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting',
	@level2type = 'COLUMN',
	@level2name = N'ProductID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Indicates the manufacturing process sequence.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting',
	@level2type = 'COLUMN',
	@level2name = N'OperationSequence'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Manufacturing location where the part is processed. Foreign key to Location.LocationID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting',
	@level2type = 'COLUMN',
	@level2name = N'LocationID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Planned manufacturing start date.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting',
	@level2type = 'COLUMN',
	@level2name = N'ScheduledStartDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Planned manufacturing end date.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting',
	@level2type = 'COLUMN',
	@level2name = N'ScheduledEndDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Actual start date.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting',
	@level2type = 'COLUMN',
	@level2name = N'ActualStartDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Actual end date.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting',
	@level2type = 'COLUMN',
	@level2name = N'ActualEndDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Number of manufacturing hours used.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting',
	@level2type = 'COLUMN',
	@level2name = N'ActualResourceHrs'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Estimated manufacturing cost.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting',
	@level2type = 'COLUMN',
	@level2name = N'PlannedCost'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Actual manufacturing cost.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting',
	@level2type = 'COLUMN',
	@level2name = N'ActualCost'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'WorkOrderRouting',
	@level2type = 'INDEX',
	@level2name = N'PK_WorkOrderRouting_WorkOrderID_ProductID_OperationSequence'
GO