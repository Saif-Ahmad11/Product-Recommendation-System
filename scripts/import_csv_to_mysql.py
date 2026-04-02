import pandas as pd
from sqlalchemy import create_engine
import os, argparse

def get_engine_from_env():
    user = os.getenv('DB_USER', 'recommender')
    pwd  = os.getenv('DB_PASS', 'recommender_pass')
    host = os.getenv('DB_HOST', '127.0.0.1')
    port = os.getenv('DB_PORT', '3306')
    db   = os.getenv('DB_NAME', 'recommender_db')
    return create_engine(f"mysql+mysqlconnector://{user}:{pwd}@{host}:{port}/{db}?charset=utf8mb4", pool_pre_ping=True)

def import_csv(path, table_name, chunksize=20000, if_exists='append'):
    engine = get_engine_from_env()
    reader = pd.read_csv(path, chunksize=chunksize, iterator=True)
    total = 0
    for chunk in reader:
        chunk.to_sql(table_name, engine, if_exists=if_exists, index=False, chunksize=chunksize, method='multi')
        total += len(chunk)
        print(f"Inserted {total} rows into {table_name}")

if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--products', help='path to products.csv')
    parser.add_argument('--ratings', help='path to ratings.csv')
    args = parser.parse_args()
    if args.products:
        import_csv(args.products, 'products')
    if args.ratings:
        import_csv(args.ratings, 'ratings')
