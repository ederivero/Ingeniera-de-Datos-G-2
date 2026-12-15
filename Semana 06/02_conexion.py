import os
import psycopg2
from dotenv import load_dotenv
# carga las variables registradas en el archivo .env como si fueran variables de entorno
load_dotenv()

conexion = psycopg2.connect(
    host = os.getenv('DB_HOST'),
    port = os.getenv('DB_PORT'),
    dbname = os.getenv('DB_NAME'),
    user = os.getenv('DB_USER'),
    password = os.getenv('DB_PASSWORD')
)

# Crea un cursor que podra ejecutarse en la base de datos (huesped en la bd)
cursor = conexion.cursor()
# Es un metodo que sirve para ejecutar una sentencia SQL
cursor.execute("SELECT version();")

# fetchone obtiene la primera fila (registro) de la consulta
print(cursor.fetchone())

# Eliminamos el cursor
cursor.close()

# Cerramos la conexion a la base de datos para evitar saturar las conexiones
conexion.close()