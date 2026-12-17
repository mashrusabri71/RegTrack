import pyodbc
import pandas as pd
df = pd.read_csv(
    "data/assessment_projects_clean.csv",
    dtype={"project_id": str})

#checks
print(df.shape)
print(df.head()) #use sample of 5 records to analyze data insted of whole 6600 records

print(df.columns.tolist()) # Ensure that the dataframes columns match our staging table
print(df.dtypes) #check data types to help identify which attributes requireconversion before we insert into SQL
print(df.isnull().sum()) # no of null values

# After the check we found out that the missing values are not properly represented by pandas in a way that PyODBC can directly insert 
# So we will conver them into Python None
# Also the date was converted into string from CSV instead of the date data type in python 
# So we will convert them into date(yyy,mm,dd) from "yyy-mm-dd"

### Updated to date ###
df["start_date"] = pd.to_datetime(df["start_date"]).dt.date
df["updated_at"] = pd.to_datetime(df["updated_at"]).dt.date             

###Convert to none type ###
df = df.astype(object)

df = df.where(df.notna() ,None)
print("##checking proponents##")
print(df.loc[df["proponent_en"].isna(),"proponent_en"].head())

###Now we are going to conver the data frame into tuples so that we can insert the values into out SQL tables ###
rows = list(df.itertuples(index=False,name=None))
print(len(rows))
print(len(rows[0]))

insert_sql = """
INSERT INTO dbo.StagingProjects(
    project_id,
project_cat_en,
project_name_en,
proponent_en,
province_codes,
location_en,
responsible_authority_en,
project_url_en,
start_date,
project_state_en,
location_type_en,
coordinates,
latitude,
longitude,
updated_at,
description_en,
OBJECTID,
source_layer

)
VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?);
"""



connection_string = (
    "DRIVER={ODBC Driver 18 for SQL Server};" 
    r"SERVER=LAPTOP-6AM6ON33\MSSQLSERVER01;"
    "DATABASE=RegTrack;"
    "Trusted_connection=yes;"
    "TrustServerCertificate=yes"
)

conn = pyodbc.connect(connection_string, timeout=10)
print("Database connected successfully!")

cursor = conn.cursor()
#cursor.execute("SELECT * FROM dbo.StagingProjects;")
try:
    cursor.execute("SELECT COUNT(*) FROM dbo.StagingProjects;") #checks the no of rows in the table
    existing_count = cursor.fetchone()[0] ##Checks if there are record in the table
    if existing_count == 0:

        cursor.executemany(insert_sql,rows )
   
#print(cursor.fetchone())
        conn.commit()
        print(f"{len(rows)} records have been inserted successfully!")

    else: 
        print(f"Staging table already contains {existing_count} records.")

except pyodbc.Error as e:
    # if there are errors in any of the rows we are going to roll back all the uncommited insertions
    print("Database error:", e)
    print("Removing all the insertions")
    conn.rollback()
finally:

    conn.close()