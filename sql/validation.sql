SELECT COUNT(*) AS total_records
FROM dbo.StagingProjects;

SELECT project_id, COUNT(*) AS occurrences
FROM dbo.StagingProjects
GROUP BY project_id
HAVING COUNT(*) > 1;

SELECT project_state_en, COUNT(*) AS total
FROM dbo.StagingProjects
GROUP BY project_state_en;

SELECT 
	ROW_NUMBER() OVER(ORDER BY project_cat_en) AS category_id,
	project_cat_en AS category_name



FROM (

	SELECT DISTINCT project_cat_en
	FROM dbo.StagingProjects
) AS unique_categories;


INSERT INTO dbo.Categories (category_id, category_name)
SELECT
	ROW_NUMBER() OVER (ORDER BY project_cat_en) AS category_id,
	project_cat_en AS category_name
FROM (
	SELECT DISTINCT project_cat_en
	FROM dbo.StagingProjects
) AS unique_categories;

SELECT * 
FROM dbo.Categories;

SELECT DISTINCT project_state_en
FROM dbo.StagingProjects;

INSERT INTO dbo.Statuses (status_id, status_name)
SELECT 
	ROW_NUMBER() OVER (ORDER BY project_state_en) AS status_id,
	project_state_en AS status_name

	FROM (
		SELECT DISTINCT project_state_en
		FROM dbo.StagingProjects
	
	) AS unique_status

SELECT COUNT(*) FROM dbo.Statuses
SELECT * FROM dbo.Statuses;

SELECT DISTINCT proponent_en
FROM dbo.StagingProjects
WHERE proponent_en IS NOT NULL;

SELECT COUNT( DISTINCT proponent_en)
FROM dbo.StagingProjects;

INSERT INTO dbo.Proponents (proponent_id, proponent_name)
SELECT 
	ROW_NUMBER() OVER(ORDER BY proponent_en) AS proponent_id,
	proponent_en AS proponent_name

	FROM(
		SELECT DISTINCT proponent_en
		FROM dbo.StagingProjects
		WHERE proponent_en IS NOT NULL
) AS unique_proponents;

SELECT COUNT(*) FROM dbo.Proponents;

SELECT DISTINCT responsible_authority_en
FROM dbo.StagingProjects
ORDER BY responsible_authority_en;

SELECT COUNT(*) FROM dbo.Authorities;

INSERT INTO dbo.Authorities (authority_id, authority_name)
SELECT
    ROW_NUMBER() OVER (ORDER BY responsible_authority_en),
    responsible_authority_en
FROM (
    SELECT DISTINCT responsible_authority_en
    FROM dbo.StagingProjects
    WHERE responsible_authority_en IS NOT NULL
) AS unique_authorities;

SELECT COUNT(*) FROM dbo.Authorities;
SELECT COUNT(*) FROM dbo.ProjectLocations;

INSERT INTO dbo.ProjectLocations (
    project_id,
    province_codes,
    location_name,
    location_type,
    latitude,
    longitude,
    coordinates,
    geo_point
)
SELECT
    project_id,
    province_codes,
    location_en,
    location_type_en,
    latitude,
    longitude,
    coordinates,
    geography::Point(latitude, longitude, 4326)
FROM dbo.StagingProjects;

SELECT COUNT(*) FROM dbo.ProjectLocations;




SELECT COUNT(*) FROM dbo.ProjectAuthorities;

INSERT INTO dbo.ProjectAuthorities (
    project_id,
    authority_id
)
SELECT DISTINCT
    s.project_id,
    a.authority_id
FROM dbo.StagingProjects AS s
INNER JOIN dbo.Authorities AS a
    ON s.responsible_authority_en = a.authority_name;

SELECT COUNT(*) AS total_records
FROM dbo.ProjectAuthorities;


SELECT 'StagingProjects' AS table_name, COUNT(*) AS total
FROM dbo.StagingProjects
UNION ALL
SELECT 'Categories', COUNT(*) FROM dbo.Categories
UNION ALL
SELECT 'Statuses', COUNT(*) FROM dbo.Statuses
UNION ALL
SELECT 'Proponents', COUNT(*) FROM dbo.Proponents
UNION ALL
SELECT 'Authorities', COUNT(*) FROM dbo.Authorities
UNION ALL
SELECT 'Projects', COUNT(*) FROM dbo.Projects
UNION ALL
SELECT 'ProjectLocations', COUNT(*) FROM dbo.ProjectLocations
UNION ALL
SELECT 'ProjectAuthorities', COUNT(*) FROM dbo.ProjectAuthorities;



SELECT COUNT(*) AS missing_proponents
FROM dbo.Projects
WHERE proponent_id IS NULL;

