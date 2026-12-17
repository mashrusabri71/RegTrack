# RegTrack
# RegTrack

## Project Motivation & Overview

After coming across the Software Developer position at ICI Innovations and learning about the company's operations, I became curious about the day-to-day challenges they address in project and regulatory information management. To explore this domain, I developed **RegTrack** as an independent, hands-on learning project.

I extracted approximately 6,600 environmental assessment records from publicly available Canadian government data, including project statuses, industry classifications, organizations, and geospatial information.

Using Python and Pandas, I cleaned, transformed, and validated the data before loading it into a normalized SQL Server database through PyODBC.

Finally, I developed an interactive Power BI dashboard that provides a bird's-eye view of environmental assessment activity across Canada, addressing questions such as:

- How many assessments are ongoing, completed, or terminated?
- How are projects distributed across provinces and industries?
- Which organizations are involved in these projects?
- How has environmental assessment activity changed over time?

Through RegTrack, I explored how complex regulatory data can be collected, structured, managed, and transformed into meaningful insights using practical software and data engineering techniques.
### Environmental Assessment Intelligence Platform

RegTrack is a data-driven environmental assessment tracking platform designed to help environmental consultants, regulatory analysts, and business development teams explore Canadian environmental assessment projects through an interactive dashboard.

## Business Problem

Although environmental assessment information is publicly available, manually researching thousands of project records, identifying relevant organizations, and comparing assessment activity across industries can be time-consuming.

RegTrack simplifies this process by transforming raw government data into structured, accessible, and interactive information.

## Dashboard Preview

![RegTrack Dashboard](dashboard/dashboard-preview.png)

## Key Features

- Interactive geographical project visualization
- 6,600 environmental assessment records
- Analysis across 12 industry categories
- Dynamic filtering by province, industry, assessment status, and proponent
- Historical assessment activity analysis
- Interactive project explorer with links to official government records

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data extraction and transformation |
| Pandas | Data cleaning and validation |
| Requests | REST API integration |
| PyODBC | SQL Server connectivity |
| Microsoft SQL Server | Relational database management |
| T-SQL | Database queries and analytical views |
| Power BI | Interactive dashboard and visualization |
| Git & GitHub | Version control |

## System Architecture

The project follows a medallion-inspired data architecture.

```mermaid
flowchart TD
    A[Government REST API] --> B[Bronze: Raw Data]
    B --> C[Silver: Python Transformation]
    C --> D[SQL Server Staging]
    D --> E[Normalized Relational Database]
    E --> F[Gold: Analytical SQL View]
    F --> G[Power BI Dashboard]
```

## Database Design

The relational database consists of seven core tables:

- Projects
- Categories
- Statuses
- Proponents
- ProjectLocations
- Authorities
- ProjectAuthorities

The database uses primary keys, foreign keys, composite keys, and check constraints to maintain referential integrity and support structured queries.

## Data Validation and Quality Assurance

Data validation was incorporated throughout the ETL pipeline.

| Validation | Result |
|---|---|
| Extracted records | 6,600 |
| Unique project identifiers | 6,600 |
| Duplicate project identifiers | 0 |
| Invalid parsed dates | 0 |
| Out-of-range coordinates | 0 |
| Records retained after transformation | 100% |

Additional validation includes:

- API pagination and record count verification
- Missing value handling
- SQL data type validation
- Coordinate range validation
- Parameterized database inserts
- Transaction management and rollback
- Assessment status reconciliation

## Dataset Overview

| Assessment Status | Records |
|---|---:|
| Completed | 5,079 |
| In Progress | 1,173 |
| Terminated | 348 |
| Total | 6,600 |

## Data Source

Public environmental assessment data provided by the Impact Assessment Agency of Canada (IAAC).

https://iaac-aeic.gc.ca/

## Current Limitations

- Geographic markers require further validation against official project locations.
- Data refresh is currently performed manually.
- Incremental database loading is not yet implemented.
- The Power BI report requires local SQL Server configuration for data refresh.
- Database population scripts and reproducibility documentation require further completion.

## Future Development

- ASP.NET Core REST API using C#
- Angular-based web application
- Automated functional and integration testing
- Scheduled data refresh
- Incremental ETL processing
- Enhanced geospatial validation
- Automated regression testing

## Author

**Mashrur Rashid**



GitHub: https://github.com/mashrusabri71
