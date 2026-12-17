from os import getenv
from dotenv import load_dotenv
from sqlalchemy import create_engine, text

load_dotenv()

# SQLALCHEMY se conecta a las bd por connectionString cadenas de conexion con un patron especifico
# dialecto://USERNAME:PASSWORD@HOST:PORT/NAME

url = f"postgresql+psycopg2://{getenv('DB_USER')}:{getenv('DB_PASSWORD')}@{getenv('DB_HOST')}:{getenv('DB_PORT')}/{getenv('DB_NAME')}"

# especificamos la conexion a nuestro sqlalchemy
engine = create_engine(url)

# la conexion se cierre automaticamente al terminar el bloque
with engine.connect() as conn:
    # text es un metodo que sirve para convertir el texto para la base de datos evitando vulnerabilidades como el sql injection 
    resultado = conn.execute(text("SELECT COUNT(*) FROM pedidos"))
    # scalar retorna la primera columna de la primera fila del resultado
    print("Total de pedidos:", resultado.scalar())

    # Parametro con nombre
    # sqlalchemy podemos poner parametros con nombre comenzando con :
    # diccionario es una coleccion de datos en la cual se representa {llave:valor}
    resultado = conn.execute(text("SELECT COUNT(*) AS pedidos, SUM(monto) AS ventas FROM pedidos WHERE estado = :estado AND fecha_pedido >= :desde "),{
        "estado":"Entregado",
        "desde":"2026-10-01"
    })
    # one > devuelve el primer registro de la consulta
    fila = resultado.one()
    # Aca ahora el nombre de las columnas se podran acceder por los puntos '.' y ya no en posiciones como en psycopg2 puro
    print("Pedidos:", fila.pedidos, ", ventas:", fila.ventas)


    # Varias filas 
    resultado = conn.execute(text("SELECT id_zona, nombre FROM zonas ORDER BY id_zona LIMIT 3"))
    for fila in resultado.mappings():
        # gracias al metodo mappings lo convierte los resultado en instancias de la tabla convirtiendo sus columnas como propiedades para que sean accedidas con el .
        print(fila.id_zona) 
        print(fila.nombre)

# Escritura
# cuando se quiera escribir se usa el begin para que haga el commit sqlalchemy
with engine.begin() as conn:
    conn.execute(text("INSERT INTO log_ejecuciones (proceso, filas) VALUES (:proceso, :filas)"), {"proceso":"sqlalchemy", "filas": 8})

with engine.connect() as conn:
    resultado = conn.execute(text("SELECT COUNT(*) FROM log_ejecuciones"))
    print("Filas en el log_ejecuciones:",resultado.scalar())