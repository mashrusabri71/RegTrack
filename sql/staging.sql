USE RegTrack;

CREATE TABLE StagingProjects(

project_id VARCHAR(16) NOT NULL,
project_cat_en NVARCHAR(50) NOT NULL, 
project_name_en NVARCHAR(250) NULL,
proponent_en NVARCHAR(120) NULL, 
province_codes NVARCHAR(30) NOT NULL,
location_en NVARCHAR(150) NULL, 
responsible_authority_en NVARCHAR(250) NOT NULL,
project_url_en NVARCHAR(250) NOT NULL, 
start_date DATE  NOT NULL, 
project_state_en NVARCHAR(30) NOT NULL, 
location_type_en NVARCHAR(30) NOT NULL,
coordinates NVARCHAR(250) NOT NULL,
latitude DECIMAL(9,6) NOT NULL,
longitude DECIMAL(9,6) NOT NULL,
updated_at DATE NOT NULL, 
description_en NVARCHAR(MAX) NULL, 
OBJECTID INT NOT NULL, 
source_layer NVARCHAR(30) NOT NULL
);