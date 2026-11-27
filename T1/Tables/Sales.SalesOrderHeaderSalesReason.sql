SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[SalesOrderHeaderSalesReason] (
	[SalesOrderID] int NOT NULL,
	[SalesReasonID] int NOT NULL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_SalesOrderHeaderSalesReason_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_SalesOrderHeaderSalesReason_SalesOrderID_SalesReasonID] PRIMARY KEY([SalesOrderID], [SalesReasonID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_SalesOrderHeaderSalesReason_SalesOrderHeader_SalesOrderID] FOREIGN KEY ([SalesOrderID])
		REFERENCES [Sales].[SalesOrderHeader] ([SalesOrderID])
	 ON DELETE CASCADE,
	CONSTRAINT [FK_SalesOrderHeaderSalesReason_SalesReason_SalesReasonID] FOREIGN KEY ([SalesReasonID])
		REFERENCES [Sales].[SalesReason] ([SalesReasonID])
	
) ON [PRIMARY]
CREATE STATISTICS [_WA_Sys_00000002_01D345B0]
ON [Sales].[SalesOrderHeaderSalesReason] ([SalesReasonID])
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Cross-reference table mapping sales orders to sales reason codes.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesOrderHeaderSalesReason'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to SalesOrderHeader.SalesOrderID.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesOrderHeaderSalesReason',
	@level2type = 'COLUMN',
	@level2name = N'SalesOrderID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key. Foreign key to SalesReason.SalesReasonID.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesOrderHeaderSalesReason',
	@level2type = 'COLUMN',
	@level2name = N'SalesReasonID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesOrderHeaderSalesReason',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SalesOrderHeaderSalesReason',
	@level2type = 'INDEX',
	@level2name = N'PK_SalesOrderHeaderSalesReason_SalesOrderID_SalesReasonID'
GO