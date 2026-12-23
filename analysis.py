"""Reproduce headline outputs: full generation code is in ../build_projects.py (seed 42).
This script prints the saved output tables for verification."""
import glob, pandas as pd
for f in sorted(glob.glob("outputs/*.csv")):
    print("\n==",f); print(pd.read_csv(f).head(15).to_string(index=False))
