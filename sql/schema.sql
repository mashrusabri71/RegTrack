USE RegTrack;
CREATE TABLE  Categories(
	category_id INT PRIMARY KEY,
	category_name NVARCHAR(50) NOT NULL
);

CREATE TABLE Statuses(
	status_id INT PRIMARY KEY,
	status_name NVARCHAR(30) NOT NULL
);

CREATE TABLE Proponents(
	proponent_id INT PRIMARY KEY, 
	proponent_name NVARCHAR(120) NOT NULL
);

CREATE TABLE Projects(
	project_id VARCHAR(16) NOT NULL,
	category_id INT NOT NULL,
	status_id INT NOT NULL, 
	proponent_id INT NULL,
	project_name NVARCHAR(250) NULL,
	description NVARCHAR(MAX) NULL,
	start_date DATE NOT NULL,
	updated_at DATE NOT NULL,
	project_url NVARCHAR(250) NOT NULL,

	CONSTRAINT PK_Projects
		PRIMARY KEY (project_id),
		
	CONSTRAINT FK_Projects_Category
		FOREIGN KEY (category_id)
		REFERENCES  Categories(category_id),

	CONSTRAINT FK_Projects_Statuses
		FOREIGN KEY (status_id)
		REFERENCES Statuses(status_id),

	CONSTRAINT FK_Projects_Proponents
		FOREIGN KEY (proponent_id)
		REFERENCES Proponents(proponent_id)


	

);

CREATE TABLE ProjectLocations(
	project_id VARCHAR(16) NOT NULL ,
	province_codes NVARCHAR(30) NOT NULL,
	location_name NVARCHAR(150) NULL,
	location_type NVARCHAR(30) NOT NULL, 
	latitude DECIMAL(9,6) NOT NULL, 
	longitude DECIMAL(9,6) NOT NULL,
	coordinates NVARCHAR(250) NOT NULL,
	geo_point GEOGRAPHY NULL,

	CONSTRAINT PK_ProjectLocations
		PRIMARY KEY (project_id),

	CONSTRAINT FK_ProjectLocations_Projects
		FOREIGN KEY (project_id)
		REFERENCES Projects(project_id),

	CONSTRAINT CK_ProjectLocations_Latitude
		CHECK (latitude Between -90 and 90),

	CONSTRAINT CK_ProjectLocations_Longitude
		CHECK (longitude Between -180 and 180)
	

	

);

CREATE TABLE Authorities(

	authority_id INT PRIMARY KEY NOT NULL,
	authority_name NVARCHAR(150) NOT NULL  

);

CREATE TABLE ProjectAuthorities(
	project_id VARCHAR(16) NOT NULL,
	authority_id INT NOT NULL,

	CONSTRAINT PK_ProjectAuthorities
		PRIMARY KEY (project_id,authority_id),

	CONSTRAINT FK_ProjectAuthorities_Projects
		FOREIGN KEY (project_id)
		REFERENCES Projects(project_id),


	CONSTRAINT FK_ProjectAuthorities_Authorities
		FOREIGN KEY (authority_id)
		REFERENCES Authorities(authority_id)

	

);
	