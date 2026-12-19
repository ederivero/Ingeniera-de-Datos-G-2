from os import getenv
import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine, text, String, Numeric
load_dotenv()

url = f"postgresql+psycopg2://{getenv('DB_USER')}:{getenv('DB_PASSWORD')}@{getenv('DB_HOST')}:{getenv('DB_PORT')}/{getenv('DB_NAME')}"

engine = create_engine(url)

# EXTRACT

sql = text("""
    SELECT p.fecha_pedido, p.monto, z.nombre AS zona
    FROM pedidos p
    INNER JOIN restaurantes r ON r.id_restaurante = p.id_restaurante 
    INNER JOIN zonas z ON z.id_zona = r.id_zona
    WHERE p.estado = :estado
""")

df = pd.read_sql(sql, engine, params={"estado": "Entregado"})

print(df.shape)

# TRANSFORM

# Transformaremos las ventas por zona y mes
# strftime > string from time > convierte de una fecha a un string
# https://www.programiz.com/python-programming/datetime/strftime
df["mes"] = pd.to_datetime(df["fecha_pedido"]).dt.strftime("%Y-%m")

resumen = df.groupby(["zona", "mes"], as_index=False).agg(pedidos=("monto", "count"), ventas=("monto", "sum"))

# Como tenemos la agrupacion por varias columnas los metodos de redondeo y otros se realizan aparte
resumen["ventas"] = resumen["ventas"].round(2)

print(resumen.shape)

# LOAD
# to_sql > guarda la info del dataframe en una tabla en la bd
# dtype es opcional ya que si no se coloca sqlalchemy agarrara los tipos de datos primitivos (char, int, float, boolean)
# el if_exists sirve para indicar que sucede si la tabla existe y si tiene valores
# replace       > elimina la tabla con un DROP TABLE y luego la crea de 0 e inserta los registros
# fail          > lanza un ValueError y no escribe nada si encuentra valores en la tabla que choquen con los que queremos ingresar
# append        > inserta las filas en la tabla existente. Conserva los datos que ya habian
# delete_rows   > borra todas las filas y conserva la estructura de la tabla y luego inserta los valores. hace un TRUNCATE (solo existe en panda 3.0>)
filas = resumen.to_sql("resumen_ventas_zona", engine, if_exists="replace", index=False, dtype={
    "zona": String(40), # a nivel de base de datos se convierte a varchar(40)
    "mes": String(7), # varchar(7)
    "ventas": Numeric(10,2) # float(10,2)
    # Si a las demas columnas no se les indica el tipo de dato sqlalchemy interferira con el tipo de dato mas comodo
    })

print("Filas escritas:",filas)

with engine.connect() as conn:
    total = conn.execute(text("SELECT COUNT(*) FROM resumen_ventas_zona")).scalar()

    print(total)