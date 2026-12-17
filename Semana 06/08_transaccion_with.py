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

try:
    with conexion: # agarramos la conexion y la usaremos dentro de todo este with
        with conexion.cursor() as cursor: # como el cursor lo vamos a utilizar aca adentro le ponemos un alias (as)
            cursor.execute("INSERT INTO log_ejecuciones (proceso, filas) VALUES (%s, %s)", ("paso_1", 1))
            cursor.execute("INSERT INTO log_ejecuciones (proceso, filas) VALUES (%s, %s)", ("paso_2", -1))
            # aca no es necesario hacer un commit ya que al usar with si este termina sin problemas y sin errores se realizara el commit automatico
except Error as error:
    print("La transaccion se detuvo", type(error).__name__)

with conexion.cursor() as cursor:
    cursor.execute("SELECT COUNT(*) FROM log_ejecuciones WHERE proceso IN ('paso_1', 'paso_2')")
    print("Filas de paso_1 y paso_2: ",cursor.fetchone()[0])

conexion.close()
