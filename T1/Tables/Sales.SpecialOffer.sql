SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Sales].[SpecialOffer] (
	[SpecialOfferID] int IDENTITY(1, 1),
	[Description] nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[DiscountPct] smallmoney NOT NULL CONSTRAINT [DF_SpecialOffer_DiscountPct] DEFAULT ((0.00)),
	[Type] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Category] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[StartDate] datetime NOT NULL,
	[EndDate] datetime NOT NULL,
	[MinQty] int NOT NULL CONSTRAINT [DF_SpecialOffer_MinQty] DEFAULT ((0)),
	[MaxQty] int,
	[rowguid] uniqueidentifier NOT NULL CONSTRAINT [DF_SpecialOffer_rowguid] DEFAULT (newid()) ROWGUIDCOL,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_SpecialOffer_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_SpecialOffer_SpecialOfferID] PRIMARY KEY([SpecialOfferID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [CK_SpecialOffer_DiscountPct] CHECK (([DiscountPct]>=(0.00))),
	CONSTRAINT [CK_SpecialOffer_EndDate] CHECK (([EndDate]>=[StartDate])),
	CONSTRAINT [CK_SpecialOffer_MaxQty] CHECK (([MaxQty]>=(0))),
	CONSTRAINT [CK_SpecialOffer_MinQty] CHECK (([MinQty]>=(0)))
) ON [PRIMARY]
CREATE UNIQUE INDEX [AK_SpecialOffer_rowguid]
 ON [Sales].[SpecialOffer] ([rowguid])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Unique nonclustered index. Used to support replication samples.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOffer',
	@level2type = 'INDEX',
	@level2name = N'AK_SpecialOffer_rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Sale discounts lookup table.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOffer'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for SpecialOffer records.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOffer',
	@level2type = 'COLUMN',
	@level2name = N'SpecialOfferID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Discount description.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOffer',
	@level2type = 'COLUMN',
	@level2name = N'Description'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Discount precentage.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOffer',
	@level2type = 'COLUMN',
	@level2name = N'DiscountPct'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Discount type category.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOffer',
	@level2type = 'COLUMN',
	@level2name = N'Type'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Group the discount applies to such as Reseller or Customer.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOffer',
	@level2type = 'COLUMN',
	@level2name = N'Category'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Discount start date.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOffer',
	@level2type = 'COLUMN',
	@level2name = N'StartDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Discount end date.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOffer',
	@level2type = 'COLUMN',
	@level2name = N'EndDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Minimum discount percent allowed.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOffer',
	@level2type = 'COLUMN',
	@level2name = N'MinQty'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Maximum discount percent allowed.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOffer',
	@level2type = 'COLUMN',
	@level2name = N'MaxQty'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'ROWGUIDCOL number uniquely identifying the record. Used to support a merge replication sample.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOffer',
	@level2type = 'COLUMN',
	@level2name = N'rowguid'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOffer',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Sales',
	@level1type = 'TABLE',
	@level1name = N'SpecialOffer',
	@level2type = 'INDEX',
	@level2name = N'PK_SpecialOffer_SpecialOfferID'
GO