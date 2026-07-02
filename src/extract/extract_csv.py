"""
==========================================================
Module: extract_csv.py

Purpose:
    Read the raw CSV dataset and return a Pandas DataFrame.

Author:
    Faizan Shaikh

Project:
    Real Estate Market Intelligence Platform
==========================================================
"""

from pathlib import Path

import pandas as pd


def extract_data(file_path: str) -> pd.DataFrame:
    """
    Extract data from a CSV file.

    Parameters
    ----------
    file_path : str
        Path to the CSV dataset.

    Returns
    -------
    pd.DataFrame
        Loaded dataset as a Pandas DataFrame.
    """

    csv_path = Path(file_path)

    if not csv_path.exists():
        raise FileNotFoundError(
            f"Dataset not found: {file_path}"
        )

    return pd.read_csv(csv_path)