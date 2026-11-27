SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [Person].[vStateProvinceCountryRegion] 
WITH SCHEMABINDING 
AS 
SELECT 
    sp.[StateProvinceID] 
    ,sp.[StateProvinceCode] 
    ,sp.[IsOnlyStateProvinceFlag] 
    ,sp.[Name] AS [StateProvinceName] 
    ,sp.[TerritoryID] 
    ,cr.[CountryRegionCode] 
    ,cr.[Name] AS [CountryRegionName]
FROM [Person].[StateProvince] sp 
    INNER JOIN [Person].[CountryRegion] cr 
    ON sp.[CountryRegionCode] = cr.[CountryRegionCode];
GO
CREATE UNIQUE CLUSTERED INDEX [IX_vStateProvinceCountryRegion]
 ON [Person].[vStateProvinceCountryRegion] ([StateProvinceID], [CountryRegionCode])
ON [PRIMARY]
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Clustered index on the view vStateProvinceCountryRegion.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'VIEW',
	@level1name = N'vStateProvinceCountryRegion',
	@level2type = 'INDEX',
	@level2name = N'IX_vStateProvinceCountryRegion'
GO
EXECUTE [sp_addextendedproperty]
	@name = N'MS_Description',
	@value = N'Joins StateProvince table with CountryRegion table.',
	@level0type = 'SCHEMA',
	@level0name = N'Person',
	@level1type = 'VIEW',
	@level1name = N'vStateProvinceCountryRegion'
GO