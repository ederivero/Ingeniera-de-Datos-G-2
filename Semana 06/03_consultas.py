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

# Con el uso del with al finalizar este bloque automaticamente se cerrara el cursor y ya no tengo que cerrarlo manualmente
with conexion.cursor() as cursor:
    cursor.execute("SELECT COUNT(*) FROM pedidos;")
    # retorna solo el primer registro de la consulta
    total = cursor.fetchone()
    print("Total de pedidos: ", total[0])

    cursor.execute("SELECT id_zona, nombre FROM zonas ORDER BY id_zona;")
    # retorna todos los registros que devuelve la consulta
    zonas = cursor.fetchall()
    print("Zonas:", len(zonas))
    for id_zona, nombre in zonas:
        print(f"{id_zona} - {nombre}")

    cursor.execute("SELECT id_pedido, monto FROM pedidos ORDER BY id_pedido;")
    # retorna la cantidad de registros que necesitemos colocandolo como parametro
    primeros = cursor.fetchmany(3)
    print("3 primeros pedidos", primeros)

conexion.close()