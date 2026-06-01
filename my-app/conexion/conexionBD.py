import importlib


class SQLServerCursorAdapter:
    def __init__(self, cursor):
        self._cursor = cursor

    def __enter__(self):
        return self

    def __exit__(self, exc_type, exc_val, exc_tb):
        self.close()

    def execute(self, query, params=None):
        if params is None:
            return self._cursor.execute(query)
        return self._cursor.execute(query, params)

    def fetchone(self):
        return self._cursor.fetchone()

    def fetchall(self):
        return self._cursor.fetchall()

    @property
    def rowcount(self):
        return self._cursor.rowcount

    def close(self):
        self._cursor.close()


class SQLServerConnectionAdapter:
    def __init__(self, connection):
        self._connection = connection

    def __enter__(self):
        return self

    def __exit__(self, exc_type, exc_val, exc_tb):
        self.close()

    def cursor(self, dictionary=False):
        return SQLServerCursorAdapter(self._connection.cursor(as_dict=dictionary))

    def commit(self):
        self._connection.commit()

    def rollback(self):
        self._connection.rollback()

    def close(self):
        self._connection.close()


def connectionBD():
    try:
        import os
        pymssql = importlib.import_module("pymssql")

        server = os.environ.get("DB_SERVER", "localhost")
        user = os.environ.get("DB_USER", "sa")
        password = os.environ.get("DB_PASSWORD", "")
        database = os.environ.get("DB_DATABASE", "crud_python")

        connection = pymssql.connect(
            server=server,
            user=user,
            password=password,
            database=database,
            charset="UTF-8",
        )
        return SQLServerConnectionAdapter(connection)

    except Exception as error:
        print(f"No se pudo conectar: {error}")
