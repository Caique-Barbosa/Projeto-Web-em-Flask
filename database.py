import os
import pymysql
from dotenv import load_dotenv

load_dotenv()

conexao = pymysql.connect(
    host='localhost',
    port=3306,
    user='root',
    password=os.getenv('MYSQL_ROOT_PASSWORD'),
    charset='utf8mb4'
)

with open('database.sql', encoding='utf-8') as arquivo:
    script = arquivo.read()

comandos = [c.strip() for c in script.split(';') if c.strip()]

with conexao.cursor() as cursor:
    for comando in comandos:
        cursor.execute(comando)
conexao.commit()

with conexao.cursor() as cursor:
    cursor.execute('SELECT id, nome, email, tipo_usuario FROM meu_banco_flask.usuarios')
    for usuario in cursor.fetchall():
        print(usuario)

conexao.close()
print('Banco de dados criado com sucesso!')
