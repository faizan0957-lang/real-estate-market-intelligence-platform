import pandas as pd


def create_location_dimension(df: pd.DataFrame) -> pd.DataFrame:
    """
    Create the Location Dimension table.
    """

    location_df = (
        df[
            [
                "State",
                "City",
                "Locality"
            ]
        ]
        .drop_duplicates()
        .reset_index(drop=True)
    )

    location_df.insert(
        0,
        "location_id",
        range(1, len(location_df) + 1)
    )

    return location_df


def create_property_dimension(df: pd.DataFrame) -> pd.DataFrame:
    """
    Create the Property Dimension table.
    """

    property_df = (
        df[
            [
                "Property_Type",
                "Furnished_Status",
                "Parking_Space",
                "Security",
                "Facing",
                "Public_Transport_Accessibility",
                "Owner_Type",
                "Availability_Status",
            ]
        ]
        .drop_duplicates()
        .reset_index(drop=True)
    )

    property_df.insert(
        0,
        "property_dim_id",
        range(1, len(property_df) + 1)
    )

    return property_df

def create_amenity_dimension(df: pd.DataFrame) -> pd.DataFrame:
    """
    Create the Amenity Dimension table.
    """

    amenities = set()

    for amenity_list in df["Amenities"].dropna():
        for amenity in amenity_list.split(","):
            amenities.add(amenity.strip())

    amenity_df = pd.DataFrame(
        {
            "amenity_name": sorted(amenities)
        }
    )

    amenity_df.insert(
        0,
        "amenity_id",
        range(1, len(amenity_df) + 1)
    )

    return amenity_df

def create_bridge_property_amenity(
    df: pd.DataFrame,
    amenity_df: pd.DataFrame,
) -> pd.DataFrame:
    """
    Create Bridge table between Property and Amenity.
    """

    amenity_lookup = dict(
        zip(
            amenity_df["amenity_name"],
            amenity_df["amenity_id"]
        )
    )

    bridge_rows = []

    for _, row in df.iterrows():

        property_id = row["ID"]

        for amenity in row["Amenities"].split(","):

            bridge_rows.append(
                {
                    "property_id": property_id,
                    "amenity_id": amenity_lookup[amenity.strip()]
                }
            )

    bridge_df = pd.DataFrame(bridge_rows)

    return bridge_df

def create_fact_table(
    df: pd.DataFrame,
    location_df: pd.DataFrame,
    property_df: pd.DataFrame,
) -> pd.DataFrame:
    """
    Create the Fact Property table.
    """

    # Merge Location IDs
    fact_df = df.merge(
        location_df,
        on=["State", "City", "Locality"],
        how="left"
    )

    # Merge Property IDs
    fact_df = fact_df.merge(
        property_df,
        on=[
            "Property_Type",
            "Furnished_Status",
            "Parking_Space",
            "Security",
            "Facing",
            "Public_Transport_Accessibility",
            "Owner_Type",
            "Availability_Status",
        ],
        how="left"
    )

    # Select only fact columns
    fact_df = fact_df[
        [
            "ID",
            "location_id",
            "property_dim_id",
            "BHK",
            "Size_in_SqFt",
            "Price_in_Lakhs",
            "Price_per_SqFt",
            "Year_Built",
            "Age_of_Property",
            "Nearby_Schools",
            "Nearby_Hospitals",
            "Floor_No",
            "Total_Floors",
        ]
    ]

    # Rename columns to match PostgreSQL schema
    fact_df = fact_df.rename(
        columns={
            "ID": "property_id",
            "BHK": "bhk",
            "Size_in_SqFt": "size_in_sqft",
            "Price_in_Lakhs": "price_in_lakhs",
            "Price_per_SqFt": "price_per_sqft",
            "Year_Built": "year_built",
            "Age_of_Property": "age_of_property",
            "Nearby_Schools": "nearby_schools",
            "Nearby_Hospitals": "nearby_hospitals",
            "Floor_No": "floor_no",
            "Total_Floors": "total_floors",
        }
    )

    return fact_df