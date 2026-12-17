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

cursor.execute(
    "INSERT INTO log_ejecuciones (proceso, filas) VALUES (%s, %s)",
    ("prueba_clase", 10)
)

# Guarda de manera permanente en la bd
conexion.commit()

cursor.execute("SELECT COUNT(*) FROM log_ejecuciones")
# fetchone retorna el primer registro de la query PERO todo el registro lo pone en una tupla que es una coleccion de datos que se representa por los parentesis (....) entonces, cada columna esta en una posicion de la tupla, por lo que en este caso al solo tener el COUNT de los registros tendremos una sola columna y para ingresar a la primera posicion de la tupla empieza en el numero 0
resultado = cursor.fetchone() # (1,) -> resultado[0] -> 1
print("Filas en la tabla:", resultado[0])

try: # intentar
    # lanzara un error ya que la columna filas tiene un validador que tiene que ser mayor o igual que 0
    cursor.execute("INSERT INTO log_ejecuciones (proceso, filas) VALUES %s,%s", ("error", -5))
    conexion.commit()
except Error as error:
    # aca ingresara si al momento de hacer cualquier parte del codigo dentro del try genera un error de tipo psycopg2.Error
    # rollback dejara todas las consultas DML que afecten la bd sin efecto dentro del try
    conexion.rollback()
    print("Error controlado:", type(error).__name__)

cursor.execute("SELECT COUNT(*) FROM log_ejecuciones")
resultado = cursor.fetchone()
print("Filas despues del rollback:", resultado[0])

cursor.close()
conexion.close()
