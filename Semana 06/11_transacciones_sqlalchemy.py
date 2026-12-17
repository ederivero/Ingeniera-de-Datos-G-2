from os import getenv
from dotenv import load_dotenv
from sqlalchemy import create_engine, text
from sqlalchemy.exc import SQLAlchemyError

load_dotenv()

# SQLALCHEMY se conecta a las bd por connectionString cadenas de conexion con un patron especifico
# dialecto://USERNAME:PASSWORD@HOST:PORT/NAME
# no hay necesidad de hacer commit ni rollback si algo falla automaticamente se hace rollback y sino, automaticamente se hace commit y eso es gracias al begin()
url = f"postgresql+psycopg2://{getenv('DB_USER')}:{getenv('DB_PASSWORD')}@{getenv('DB_HOST')}:{getenv('DB_PORT')}/{getenv('DB_NAME')}"

engine = create_engine(url)

with engine.connect() as conn:
    resultado = conn.execute(text("SELECT COUNT(*) FROM log_ejecuciones"))
    print("Filas en el log_ejecuciones:",resultado.scalar())

try:
    with engine.begin() as conn:
        conn.execute(text("INSERT INTO log_ejecuciones (proceso, filas) VALUES ('ok_1', 1)"))
        conn.execute(text("INSERT INTO log_ejecuciones (proceso, filas) VALUES ('malo', -1)")) # fallara
except SQLAlchemyError as error:
    print("Se deshizo todo:", type(error).__name__)

with engine.connect() as conn:
    resultado = conn.execute(text("SELECT COUNT(*) FROM log_ejecuciones"))
    print("Filas en el log_ejecuciones:",resultado.scalar())