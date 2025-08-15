import pandas as pd
from pathlib import Path

# Dossier contenant les CSV
root_dir = Path(__file__).parent.parent.parent.parent.parent
data_dir = root_dir / "data"
summary_file = root_dir / "summary.txt"

with open(summary_file, "w") as f:
    # Boucle sur les CSV et les importe en tables
    for file in data_dir.glob("*.csv"):
        df = pd.read_csv(file)
        table_name = file.stem.lower()  # nom de table en minuscule pour Postgres
        f.write(f"\nTable Name: {table_name}\n")
        df.info(buf=f)

