import pandas as pd


from sqlalchemy import create_engine
from sqlalchemy.engine import URL


def create_connection():

    url = URL.create(
        drivername="postgresql+psycopg2",
        username="postgres",
        password="Faizan@810",
        host="localhost",
        port=5432,
        database="real_estate_market_intelligence",
    )

    return create_engine(url)

def load_table(
    dataframe: pd.DataFrame,
    table_name: str,
    engine,
):
    """
    Load a DataFrame into PostgreSQL.
    """
    print(f"Loading {table_name}...")
    print(dataframe.head())
    print(f"Rows: {len(dataframe)}")

    dataframe.to_sql(
        table_name,
        engine,
        if_exists="append",
        index=False,
    )

    print(f"✅ Loaded {len(dataframe)} rows into {table_name}")