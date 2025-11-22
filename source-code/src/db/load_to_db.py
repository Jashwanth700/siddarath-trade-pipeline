from sqlalchemy import create_engine
import pandas as pd
import os

def load_csv_to_db(csv_path, conn_string, table_name='shipments', if_exists='replace'):
    engine = create_engine(conn_string)
    df = pd.read_csv(csv_path)
    df.to_sql(table_name, engine, index=False, if_exists=if_exists, chunksize=1000)
    print(f'Loaded {len(df)} rows into {table_name}')

if __name__ == '__main__':
    # Example usage:
    # load_csv_to_db('data/processed/trade_cleaned.csv', 'postgresql+psycopg2://user:pass@localhost/trade_analysis')
    print('Edit this file with your DB connection string and run.')
