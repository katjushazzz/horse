SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE [Production].[Location]
(
	[LocationID] smallint NOT NULL,
	[Name] [dbo].Name COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[CostRate] smallmoney NOT NULL CONSTRAINT [DF_Location_CostRate] DEFAULT ((0.00)),
	[Availability] decimal(8, 2) NOT NULL CONSTRAINT [DF_Location_Availability] DEFAULT ((0.00)),
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_Location_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_Location_LocationID] PRIMARY KEY ([LocationID]),
	CONSTRAINT [CK_Location_CostRate] CHECK ([CostRate]>=(0.00)),
	CONSTRAINT [CK_Location_Availability] CHECK ([Availability]>=(0.00))
) ON [PRIMARY];

CREATE UNIQUE NONCLUSTERED INDEX [AK_Location_Name] ON [Production].[Location] ([Name]);
GO

EXEC sys.sp_addextendedproperty @name = N'MS_Description', @value = N'Product inventory and manufacturing locations.', @level0type = N'SCHEMA', @level0name = N'Production', @level1type = N'TABLE', @level1name = N'Location';
GO

EXEC sys.sp_addextendedproperty @name = N'MS_Description', @value = N'Primary key for Location records.', @level0type = N'SCHEMA', @level0name = N'Production', @level1type = N'TABLE', @level1name = N'Location', @level2type = N'COLUMN', @level2name = N'LocationID';
GO

EXEC sys.sp_addextendedproperty @name = N'MS_Description', @value = N'Location description.', @level0type = N'SCHEMA', @level0name = N'Production', @level1type = N'TABLE', @level1name = N'Location', @level2type = N'COLUMN', @level2name = N'Name';
GO

EXEC sys.sp_addextendedproperty @name = N'MS_Description', @value = N'Standard hourly cost of the manufacturing location.', @level0type = N'SCHEMA', @level0name = N'Production', @level1type = N'TABLE', @level1name = N'Location', @level2type = N'COLUMN', @level2name = N'CostRate';
GO

EXEC sys.sp_addextendedproperty @name = N'MS_Description', @value = N'Work capacity (in hours) of the manufacturing location.', @level0type = N'SCHEMA', @level0name = N'Production', @level1type = N'TABLE', @level1name = N'Location', @level2type = N'COLUMN', @level2name = N'Availability';
GO

EXEC sys.sp_addextendedproperty @name = N'MS_Description', @value = N'Date and time the record was last updated.', @level0type = N'SCHEMA', @level0name = N'Production', @level1type = N'TABLE', @level1name = N'Location', @level2type = N'COLUMN', @level2name = N'ModifiedDate';
GO
