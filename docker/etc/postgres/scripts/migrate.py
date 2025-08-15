import pandas as pd
from pathlib import Path
from sqlalchemy import create_engine

# Paramètres de connexion Postgres
DB_USER = "postgres"
DB_PASSWORD = "password"
DB_HOST = "localhost"
DB_PORT = 5432
DB_NAME = "postgres"
SCHEMA = "f1_analysis"

# Crée un moteur SQLAlchemy pour Postgres
engine = create_engine(f"postgresql+psycopg2://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}")

# Dossier contenant les CSV
data_dir = Path(__file__).parent.parent.parent.parent.parent / "data"

# Boucle sur les CSV et les importe en tables
for file in data_dir.glob("*.csv"):
    df = pd.read_csv(file)
    table_name = file.stem.lower()  # nom de table en minuscule pour Postgres
    df.to_sql(table_name, engine, schema=SCHEMA, if_exists="replace", index=False)
    print(f"Table '{SCHEMA}.{table_name}' importée avec succès.")

# Ferme la connexion
engine.dispose()