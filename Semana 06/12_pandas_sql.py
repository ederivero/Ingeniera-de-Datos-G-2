from os import getenv
import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine, text

load_dotenv()

url = f"postgresql+psycopg2://{getenv('DB_USER')}:{getenv('DB_PASSWORD')}@{getenv('DB_HOST')}:{getenv('DB_PORT')}/{getenv('DB_NAME')}"

engine = create_engine(url)

# Obtener la informacion de una tabla completa y la vamos a cargar a nuestro Dataframe
# Pandas siempre debemos usar conexion con sqlalchemy, no directamente con psycopg u otro conector ya que nos arrojara una advertencia de seguridad
zonas = pd.read_sql(text("SELECT * FROM zonas ORDER BY id_zona"), engine)
# muestra la cantidad de (filas,columnas)
print(zonas.shape)
# muestra la informacion que tenemos en nuestro dataframe junto con sus cabeceras
# https://pandas.pydata.org/docs/reference/api/pandas.DataFrame.head.html#pandas.DataFrame.head
print(zonas.head(5))

# Consulta con parametros
sql = text("""SELECT p.id_pedido , p.fecha_pedido, p.monto, p.minutos_entrega,
		r.nombre AS restaurante, r.tipo_cocina, z.nombre AS zona
FROM pedidos p 
INNER JOIN restaurantes r ON r.id_restaurante = p.id_restaurante 
INNER JOIN zonas z ON z.id_zona = r.id_zona 
WHERE p.estado = :estado
""")


df= pd.read_sql(sql,engine, params={"estado":"Entregado"})
print(df.shape)
# muestra la configuracion de cada una de las columnas de mi df
# https://pandas.pydata.org/docs/reference/api/pandas.DataFrame.dtypes.html#pandas.DataFrame.dtypes
print(df.dtypes)

# pandas brinda una serie de herramientas para mejorar el proceso de Transformacion de nuestro ETL
# https://pandas.pydata.org/docs/reference/api/pandas.Series.sum.html#pandas.Series.sum
print("Ventas totales", round(df["monto"].sum(),2))

# Analisis
# al usar el metodo agg crearemos columnas en un dataframe temporal que agruparan la data en base a la columna indicada y a la funcion indicada
# en el primer caso crearemos una columna llamada pedidos que contara todos los id_pedidos y en la segunda crearemos una columna llamada ventas
# que sera el resultante de la suma de la columna monto y seran agrupados estos valores por el tipo_cocina, asi mismo se puede usar la funcion de sort_values para poder hacer el ordenamiento de los datos usando estas nuevas columnas
por_tipo = df.groupby("tipo_cocina").agg(pedidos=("id_pedido","count"), ventas=("monto","sum")).sort_values("ventas", ascending=False).round(2)
print(por_tipo)