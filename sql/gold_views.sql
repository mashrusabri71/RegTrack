USE RegTrack;
GO

IF SCHEMA_ID('gold') IS NULL
    EXEC('CREATE SCHEMA gold AUTHORIZATION dbo');
GO


SELECT name
FROM sys.schemas
WHERE name = 'gold';

GO
CREATE OR ALTER VIEW gold.vw_ProjectOverview AS
SELECT
    p.project_id,
    p.project_name,
    c.category_name,
    st.status_name,
    COALESCE(pr.proponent_name, 'Unknown') AS proponent_name,
    l.province_codes,
    l.location_name,
    l.latitude,
    l.longitude,
    p.start_date,
    p.updated_at,
    p.project_url,
    CASE
        WHEN st.status_name = 'In progress'
        THEN DATEDIFF(DAY, p.start_date, GETDATE())
        ELSE NULL
    END AS active_assessment_age_days
FROM dbo.Projects AS p
INNER JOIN dbo.Categories AS c
    ON p.category_id = c.category_id
INNER JOIN dbo.Statuses AS st
    ON p.status_id = st.status_id
LEFT JOIN dbo.Proponents AS pr
    ON p.proponent_id = pr.proponent_id
LEFT JOIN dbo.ProjectLocations AS l
    ON p.project_id = l.project_id;
GO

SELECT COUNT(*) AS total_projects
FROM gold.vw_ProjectOverview;

SELECT TOP 10 *
FROM gold.vw_ProjectOverview;