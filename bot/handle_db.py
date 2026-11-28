import os

from psycopg_pool import AsyncConnectionPool

def create_pool():
    return AsyncConnectionPool(
        os.environ["DATABASE_URL"] ,
        min_size=1 ,
        max_size=5 ,
        open=False ,
    )
