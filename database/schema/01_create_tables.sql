-- ==========================================================
-- Project : Real Estate Market Intelligence Platform
-- Database: PostgreSQL
-- Author  : Faizan Shaikh
-- Purpose : Create Data Warehouse Schema
-- ==========================================================

-- ==========================================================
-- Dimension Table: Location
-- ==========================================================

CREATE TABLE dim_location(

    location_id SERIAL PRIMARY KEY,

    state VARCHAR(100) NOT NULL,

    city VARCHAR(100) NOT NULL,

    locality VARCHAR(150) NOT NULL,

    CONSTRAINT uq_location
       UNIQUE (state, city, locality)

);


-- ==========================================================
-- Dimension Table: Property
-- ==========================================================

CREATE TABLE dim_property (

    property_dim_id SERIAL PRIMARY KEY,

    property_type VARCHAR(50) NOT NULL,

    furnished_status VARCHAR(50) NOT NULL,

    parking_space BOOLEAN NOT NULL,

    security BOOLEAN NOT NULL,

    facing VARCHAR(30) NOT NULL,

    public_transport_accessibility VARCHAR(30) NOT NULL,

    owner_type VARCHAR(30) NOT NULL,

    availability_status VARCHAR(30) NOT NULL

);

-- ==========================================================
-- Dimension Table: Amenity
-- ==========================================================

CREATE TABLE dim_amenity (

    amenity_id SERIAL PRIMARY KEY,

    amenity_name VARCHAR(100) UNIQUE NOT NULL

);

-- ==========================================================
-- Bridge Table: Property - Amenity
-- ==========================================================

CREATE TABLE bridge_property_amenity (

    property_id INTEGER NOT NULL,

    amenity_id INTEGER NOT NULL,

    PRIMARY KEY (property_id, amenity_id),

    CONSTRAINT fk_bridge_property
        FOREIGN KEY (property_id)
        REFERENCES fact_property(property_id),

    CONSTRAINT fk_bridge_amenity
        FOREIGN KEY (amenity_id)
        REFERENCES dim_amenity(amenity_id)

);

-- ==========================================================
-- Fact Table: Property
-- ==========================================================

CREATE TABLE fact_property (

    property_id INTEGER PRIMARY KEY,

    location_id INTEGER NOT NULL,

    property_dim_id INTEGER NOT NULL,

    bhk SMALLINT NOT NULL,

    size_in_sqft INTEGER NOT NULL,

    price_in_lakhs NUMERIC(10,2) NOT NULL,

    price_per_sqft NUMERIC(10,2) NOT NULL,

    year_built SMALLINT NOT NULL,

    age_of_property SMALLINT NOT NULL,

    nearby_schools SMALLINT NOT NULL,

    nearby_hospitals SMALLINT NOT NULL,

    floor_no SMALLINT,

    total_floors SMALLINT,

    CONSTRAINT fk_location
        FOREIGN KEY (location_id)
        REFERENCES dim_location(location_id),

    CONSTRAINT fk_property_dimension
        FOREIGN KEY (property_dim_id)
        REFERENCES dim_property(property_dim_id)

);

