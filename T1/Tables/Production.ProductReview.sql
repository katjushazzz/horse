SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [Production].[ProductReview] (
	[ProductReviewID] int IDENTITY(1, 1),
	[ProductID] int NOT NULL,
	[ReviewerName] [dbo].[Name] NOT NULL,
	[ReviewDate] datetime NOT NULL CONSTRAINT [DF_ProductReview_ReviewDate] DEFAULT (getdate()),
	[EmailAddress] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Rating] int NOT NULL,
	[Comments] nvarchar(3850) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[ModifiedDate] datetime NOT NULL CONSTRAINT [DF_ProductReview_ModifiedDate] DEFAULT (getdate()),
	CONSTRAINT [PK_ProductReview_ProductReviewID] PRIMARY KEY([ProductReviewID]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_ProductReview_Product_ProductID] FOREIGN KEY ([ProductID])
		REFERENCES [Production].[Product] ([ProductID])
	,
	CONSTRAINT [CK_ProductReview_Rating] CHECK (([Rating]>=(1) AND [Rating]<=(5)))
) ON [PRIMARY]
CREATE INDEX [IX_ProductReview_ProductID_Name]
 ON [Production].[ProductReview] ([ProductID], [ReviewerName])
INCLUDE ([Comments])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Nonclustered index.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductReview',
	@level2type = 'INDEX',
	@level2name = N'IX_ProductReview_ProductID_Name'
GO
CREATE FULLTEXT INDEX ON [Production].[ProductReview]
	([Comments] LANGUAGE English)
	KEY INDEX [PK_ProductReview_ProductReviewID] ON ([AW2016FullTextCatalog], FILEGROUP [PRIMARY]) WITH (CHANGE_TRACKING = AUTO, STOPLIST = SYSTEM)
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Customer reviews of products they have purchased.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductReview'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Primary key for ProductReview records.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductReview',
	@level2type = 'COLUMN',
	@level2name = N'ProductReviewID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product identification number. Foreign key to Product.ProductID.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductReview',
	@level2type = 'COLUMN',
	@level2name = N'ProductID'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Name of the reviewer.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductReview',
	@level2type = 'COLUMN',
	@level2name = N'ReviewerName'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date review was submitted.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductReview',
	@level2type = 'COLUMN',
	@level2name = N'ReviewDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Reviewer''s e-mail address.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductReview',
	@level2type = 'COLUMN',
	@level2name = N'EmailAddress'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product rating given by the reviewer. Scale is 1 to 5 with 5 as the highest rating.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductReview',
	@level2type = 'COLUMN',
	@level2name = N'Rating'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Reviewer''s comments',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductReview',
	@level2type = 'COLUMN',
	@level2name = N'Comments'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Date and time the record was last updated.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductReview',
	@level2type = 'COLUMN',
	@level2name = N'ModifiedDate'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index created by a primary key constraint.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'TABLE',
	@level1name = N'ProductReview',
	@level2type = 'INDEX',
	@level2name = N'PK_ProductReview_ProductReviewID'
GO