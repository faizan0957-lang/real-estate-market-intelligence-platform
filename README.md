# 🏠 Real Estate Market Intelligence Platform | End-to-End Data Analytics Project

A complete end-to-end Data Analytics project that transforms raw real estate data into actionable business insights using Python, PostgreSQL, SQL, and Power BI.

This project demonstrates a complete analytics workflow including data extraction, transformation, loading (ETL), data warehousing, SQL analysis, and interactive dashboard development.


## 📌 Project Overview

The Real Estate Market Intelligence Platform is an end-to-end Data Analytics project developed to analyze residential property data across India.

The project follows a complete analytics lifecycle:

- Extract raw housing data from CSV files
- Transform and clean the dataset using Python
- Load the processed data into a PostgreSQL data warehouse
- Perform business analysis using SQL
- Build an interactive Executive Dashboard in Power BI
- Generate business insights for decision-makers

The dashboard enables users to explore market trends, compare property prices, analyze locations, and monitor important real estate KPIs.


## 🛠️ Technology Stack

| Category                |      Technology        |
|-------------------------|------------------------|
| Programming Language    |         Python         |
| Data Processing         |         Pandas         |
| Database                |       PostgreSQL       |
| Query Language          |          SQL           |
| Business Intelligence   |        Power BI        |
| Version Control         |      Git & GitHub      |
| Development Environment |        VS  Code        |


### Python Libraries

- Pandas
- SQLAlchemy
- psycopg2


## 🏗️ Project Architecture

The project follows a complete ETL (Extract, Transform, Load) pipeline before delivering business insights through an interactive Power BI dashboard.

```
                  Raw CSV Dataset
                         │
                         ▼
              Python ETL Pipeline
       (Extract → Transform → Load)
                         │
                         ▼
              PostgreSQL Data Warehouse
                         │
          ┌──────────────┼──────────────┐
          ▼              ▼              ▼
     Dimension      Dimension      Fact Table
       Tables          Tables
                         │
                         ▼
                Power BI Data Model
                         │
                         ▼
                   DAX Measures
                         │
                         ▼
             Executive Dashboard
                         │
                         ▼
              Business Decision Making
```


## 🗄️ Data Warehouse Design

A Star Schema was implemented to support efficient analytical queries and dashboard reporting.

### Fact Table

- **fact_property**
  - Stores property-level transactional data.
  - Contains numerical measures such as:
    - Property Price
    - Property Size
    - BHK
    - Price per SqFt
    - Nearby Schools
    - Nearby Hospitals

### Dimension Tables

- **dim_location**
  - State
  - City
  - Locality

- **dim_property**
  - Property Type
  - Furnished Status
  - Parking Space
  - Security
  - Facing
  - Owner Type
  - Availability Status

- **dim_amenity**
  - Amenity Name

### Bridge Table

- **bridge_property_amenity**

Since one property can have multiple amenities and one amenity can belong to multiple properties, a many-to-many relationship was resolved using a bridge table.


## 🗺️ Data Model

The following model represents the Star Schema implemented in Power BI.

![Data Model](docs/DataModel.png)



## ⚙️ ETL Pipeline

The project follows a structured ETL (Extract, Transform, Load) process developed using Python.

### Extract

- Loaded a dataset containing 250,000 residential property records from a CSV file using Pandas.

### Transform

The dataset was cleaned and transformed by:

- Removing duplicate records
- Creating Location Dimension
- Creating Property Dimension
- Creating Amenity Dimension
- Creating Bridge Table for Property–Amenity relationships
- Creating the Fact Table
- Standardizing column names
- Converting categorical values into appropriate formats

### Load

The transformed data was loaded into a PostgreSQL data warehouse using SQLAlchemy, creating a clean Star Schema ready for analysis in Power BI.


## 📊 Power BI Executive Dashboard

An interactive Executive Dashboard was developed using Power BI to provide decision-makers with a comprehensive overview of the residential real estate market.

### Dashboard Features

- Executive KPI Cards
- Interactive State Filter
- Interactive City Filter
- Property Type Filter
- Cross-filtering between visuals
- Professional executive dashboard layout
- Interactive visualizations for real estate market analysis

### Key Performance Indicators (KPIs)

- Total Properties
- Total Market Value
- Average Property Price
- Average Price per Square Foot
- Average BHK

### Dashboard Visualizations

- Top 10 Cities by Total Market Value
- Top 10 States by Total Market Value
- Furnished Status Distribution
- Average Property Size by Property Type
- Property Age Distribution
- Properties by Owner Type


## 📷 Dashboard Preview

Below is the Executive Dashboard developed in Power BI.

![Executive Dashboard](dashboard/ExecutiveDashboard.png)


## 📈 Business Insights

The dashboard enables users to answer important business questions, including:

- Which cities have the highest real estate market value?
- Which states contribute the most to the overall market?
- How does property age distribution vary across the dataset?
- What is the distribution of furnished, semi-furnished, and unfurnished properties?
- Which property types have the largest average property size?
- What is the distribution of properties by owner type?

These insights can help real estate companies, investors, and analysts identify market trends and support data-driven decision-making.


## 📂 Project Structure

```text
real-estate-market-intelligence-platform/
│
├── dashboard/          # Power BI dashboard and screenshots
├── data/               # Raw dataset
├── database/           # SQL schema and queries
├── docs/               # Project documentation
├── notebooks/          # Data profiling notebook
├── src/
│   ├── extract/
│   ├── transform/
│   ├── load/
│   └── pipeline.py
│
├── .gitignore
└── README.md
```


## 📊 Dataset

- Source: Residential Housing Dataset
- Total Records: 250,000
- Total Features: 23
- Property Types:
  - Apartment
  - Villa
  - Independent House

  

## ▶️ How to Run

1. Clone the repository

```bash
git clone https://github.com/faizan0957-lang/real-estate-market-intelligence-platform.git
```

2. Create and activate a virtual environment

```bash
python -m venv .venv
```

3. Install the required Python libraries

```bash
pip install pandas sqlalchemy psycopg2
```

4. Configure your PostgreSQL database.

5. Run the ETL pipeline

```bash
python src/pipeline.py
```

6. Open the Power BI (.pbix) file to explore the interactive dashboard.


## 🚀 Future Improvements

- Add real-time property listings using APIs
- Build predictive house price models using Machine Learning
- Deploy dashboards using Power BI Service
- Develop a web-based analytics portal
- Integrate geospatial analysis with interactive maps
- Add automated data refresh pipelines


## 👨‍💻 Author

GitHub Profile: **faizan0957-lang**

- B.Sc. Statistics Student
- Aspiring Data Analyst
- Mumbai, India

GitHub:
https://github.com/faizan0957-lang


## 📜 License

This project is developed for educational and portfolio purposes.


