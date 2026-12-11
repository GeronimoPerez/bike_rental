# Bike Rental Data Management

This is a project from Codecademy's Data Engineer course.


# Project Description

Project to create a relational database with analytics-ready views connecting Citi Bike and weather datasets. The project involved:

-   Inspecting and cleaning both datasets
-   Developing a relational database structure
-   Implementing the database in PostgreSQL and inserting the dataset
-   Developing flexible analytics-ready views on top of the relational database

##  Folder Structure

-   `citibike.ipynb`: Prepare the data for inserting into the database
-   `tables.sql`: SQL queries to create the database tables
-   `views.sql`: SQL queries to create the database views
-   `ERD.pdf`: Entity relationship diagram for the database

### `Data`

-   `newark_airport_2016.csv`:  Weather data from Newark airport
-   `JC-2016xx-citibike-tripdata.csv`:  Twelve files each containing one month of Citi Bike data from Jersey City
    -   Replace  `xx`  with the number of each month

### `Data-dictionaries`

-   `citibike.pdf`:  Details on the Citi Bike data files from Citi Bike's website
-   `weather.pdf`:  Details on the weather data from NOAA's website

## How to Run

1.  Create an empty PostgreSQL database.
2.  Run `tables.sql` to create the tables.
3.  Open `citibike.ipynb`, put your database connection string in the `create_engine(...)` line, uncomment the `to_sql` lines and run all cells to load the data.
4.  Run `views.sql` to create the views.

## Example Result

`monthly_info` (selected columns):

| month | avg daily trips | total trips | trips over 24 h | rain days |
|------:|----------------:|------------:|----------------:|----------:|
| 1     | 241             | 7,479       | 6               | 10        |
| 4     | 545             | 16,342      | 3               | 10        |
| 8     | 1,102           | 34,149      | 12              | 9         |
| 12    | 488             | 15,113      | 5               | 11        |

Trips grow from about 240 a day in January to more than 1,100 a day in August and September, then drop again in winter.
