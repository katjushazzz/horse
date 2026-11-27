SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [Production].[vProductAndDescription] 
WITH SCHEMABINDING 
AS 
-- View (indexed or standard) to display products and product descriptions by language.
SELECT 
    p.[ProductID] 
    ,p.[Name] 
    ,pm.[Name] AS [ProductModel] 
    ,pmx.[CultureID] 
    ,pd.[Description] 
FROM [Production].[Product] p 
    INNER JOIN [Production].[ProductModel] pm 
    ON p.[ProductModelID] = pm.[ProductModelID] 
    INNER JOIN [Production].[ProductModelProductDescriptionCulture] pmx 
    ON pm.[ProductModelID] = pmx.[ProductModelID] 
    INNER JOIN [Production].[ProductDescription] pd 
    ON pmx.[ProductDescriptionID] = pd.[ProductDescriptionID];
GO
CREATE UNIQUE CLUSTERED INDEX [IX_vProductAndDescription]
 ON [Production].[vProductAndDescription] ([CultureID], [ProductID])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index on the view vProductAndDescription.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'VIEW',
	@level1name = N'vProductAndDescription',
	@level2type = 'INDEX',
	@level2name = N'IX_vProductAndDescription'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Product names and descriptions. Product descriptions are provided in multiple languages.',
	@level0type = 'SCHEMA',
	@level0name = N'Production',
	@level1type = 'VIEW',
	@level1name = N'vProductAndDescription'
GO