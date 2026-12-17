# Crear una tabla log_pruebas (id SERIAL PRIMARY KEY, mensaje TEXT NOT NULL)
# Insertar 3 registros usando EXECUTEMANY
# insertar un cuarto registro con el valor de mensaje en NULL. capturar el error y ejecutar un roll (o usar un with)
# Imprimir el total de filas que deberia ser 3
from os import getenv
from psycopg2 import connect, Error
from dotenv import load_dotenv
load_dotenv()

conexion = connect(
    host = getenv('DB_HOST'),
    port = getenv('DB_PORT'),
    dbname = getenv('DB_NAME'),
    user = getenv('DB_USER'),
    password = getenv('DB_PASSWORD')
)

cursor = conexion.cursor()

cursor.execute("""
CREATE TABLE IF NOT EXISTS log_pruebas (
        id_log   SERIAL PRIMARY KEY,
        mensaje    TEXT NOT NULL
    );
""")

conexion.commit()

mensajes = [("1"),("2"),("3")]

cursor.executemany("INSERT INTO log_pruebas (mensaje) VALUES (%s)", mensajes)
conexion.commit()

try:
    with conexion:
        with conexion.cursor() as cursor:
            cursor.execute("INSERT INTO log_pruebas (mensaje) VALUES (%s)", (None))

except Error as error:
    print("Error al guardar el registro", type(error).__name__)


with conexion.cursor() as cursor:
    cursor.execute("SELECT COUNT(*) FROM log_pruebas")
    print("Numero de registros:", cursor.fetchone()[0])

conexion.close()