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

# para modificar la data de la bd tenemos que hacer commit en la bd como si fueran transacciones
cursor = conexion.cursor()

cursor.execute("""
CREATE TABLE IF NOT EXISTS log_ejecuciones (
        id_log   SERIAL PRIMARY KEY,
        fecha    TIMESTAMP NOT NULL DEFAULT NOW(),
        proceso  VARCHAR(50) NOT NULL,
        filas    INTEGER NOT NULL CHECK (filas >= 0)
    );
""")

# guardar de manera permanente los cambios
conexion.commit()

# si en el caso hubiese algun error 
# conexion.rollback()

conexion.close()