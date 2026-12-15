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

with conexion.cursor() as cursor:
    sql = """
    SELECT COUNT(*), SUM(monto)
    FROM pedidos
    WHERE estado = %s AND fecha_pedido >= %s;
    """
    cursor.execute(sql, ('Entregado', '2026-10-01'))
    # Si un resultado nos da varios valores, estos los podemos guardar en variables independientes
    cantidad, ventas = cursor.fetchone()
    print("Pedidos entregados desde octubre:", cantidad, " total de ventas:", ventas)

conexion.close()