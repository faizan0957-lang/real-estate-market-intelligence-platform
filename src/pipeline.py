from load.load_data import create_connection, load_table
from extract.extract_csv import extract_data

from transform.transform_data import (
    create_location_dimension,
    create_property_dimension,
    create_amenity_dimension,
    create_bridge_property_amenity,
    create_fact_table,
)


def main():

    print("=" * 50)
    print("Starting ETL Pipeline...")
    print("=" * 50)

    # -----------------------------
    # Extract
    # -----------------------------
    df = extract_data("data/raw/india_housing_prices.csv")

    print(f"Dataset Loaded: {df.shape}")

    # -----------------------------
    # Transform
    # -----------------------------
    location_df = create_location_dimension(df)
    property_df = create_property_dimension(df)
    amenity_df = create_amenity_dimension(df)
    bridge_df = create_bridge_property_amenity(df,amenity_df,)
    fact_df = create_fact_table(df, location_df, property_df)

    print(f"Location Dimension : {location_df.shape}")
    print(f"Property Dimension : {property_df.shape}")
    print(f"Amenity Dimension : {amenity_df.shape}")
    print(f"Bridge Table      : {bridge_df.shape}")
    print(f"Fact Table         : {fact_df.shape}")
    
    print("\nETL Transformation Completed Successfully!")

    # -----------------------------
    # Prepare dimensions for PostgreSQL
    # -----------------------------

    # Location column names
    location_df = location_df.rename(
        columns={
            "State": "state",
            "City": "city",
            "Locality": "locality",
        }
    )

    # Property column names
    property_df = property_df.rename(
        columns={
            "Property_Type": "property_type",
            "Furnished_Status": "furnished_status",
            "Parking_Space": "parking_space",
            "Security": "security",
            "Facing": "facing",
            "Public_Transport_Accessibility": "public_transport_accessibility",
            "Owner_Type": "owner_type",
            "Availability_Status": "availability_status",
        }
    )

    # Convert Yes / No → Boolean
    property_df["parking_space"] = property_df["parking_space"].map(
        {
            "Yes": True,
            "No": False,
        }
    )

    property_df["security"] = property_df["security"].map(
        {
            "Yes": True,
            "No": False,
        }
    )

    # -----------------------------
    # Load
    # -----------------------------
    print("\nConnecting to PostgreSQL...")

    engine = create_connection()

    print("Loading tables...\n")

    load_table(location_df, "dim_location", engine)
    load_table(property_df, "dim_property", engine)
    load_table(amenity_df, "dim_amenity", engine)
# Load fact table BEFORE the bridge table
    load_table(fact_df, "fact_property", engine)
# Now the foreign key exists
    load_table(bridge_df, "bridge_property_amenity", engine)

    print("\n✅ ETL Pipeline Completed Successfully!")


if __name__ == "__main__":
    main()