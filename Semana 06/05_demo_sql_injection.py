from os import getenv
from psycopg2 import connect
from dotenv import load_dotenv
load_dotenv()

conexion = connect(
    host = getenv('DB_HOST'),
    port = getenv('DB_PORT'),
    dbname = getenv('DB_NAME'),
    user = getenv('DB_USER'),
    password = getenv('DB_PASSWORD')
)

entrada = "x' OR '1' = '1"

with conexion.cursor() as cursor:
    sql_mal = f"SELECT COUNT(*) FROM restaurantes WHERE nombre = '{entrada}'"
    cursor.execute(sql_mal)
    print("Con f-string devuelve:", cursor.fetchone()[0], "(todos los restaurantes)")

    sql_bien = "SELECT COUNT(*) FROM restaurantes WHERE nombre = %s"
    cursor.execute(sql_bien,(entrada,))
    print("Con parametro devuelve:", cursor.fetchone()[0])
        

conexion.close()