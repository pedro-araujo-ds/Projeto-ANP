from pathlib import Path
import csv
import sqlite3


RAIZ = Path(__file__).resolve().parent.parent
PASTA_CSV = RAIZ / "data" / "raw" 
CAMINHO_BANCO = RAIZ / "data" / "db" / "combustiveis.db"
CAMINHO_SQL = RAIZ / "sql" / "01_cria_tabela_bruta.sql"


def conta_linhas(caminho):
    with open(caminho, encoding='utf-8-sig', newline="") as f:
        leitor = csv.reader(f, delimiter=";")
        next(leitor)  # Pular cabeçalho
        quantidade = 0
        for linha in leitor:
            quantidade += 1
    return quantidade

arquivos = sorted(PASTA_CSV.rglob("*.csv"))

CAMINHO_BANCO.parent.mkdir(parents=True, exist_ok=True)
conexao = sqlite3.connect(CAMINHO_BANCO)
comandos_sql = CAMINHO_SQL.read_text(encoding='utf-8')
conexao.executescript(comandos_sql)


marcadores = ", ".join(["?"] * 16)
comando_insert = f"INSERT INTO precos_brutos VALUES ({marcadores})"

total_esperado = 0

for arquivo in arquivos:
    print(arquivo.name)

    with open(arquivo, encoding='utf-8-sig', newline="") as f:
        leitor = csv.reader(f, delimiter=';')
        next(leitor)  # Pular cabeçalho
        cursor = conexao.cursor()
        cursor.executemany(comando_insert, leitor)

    linhas_csv = conta_linhas(arquivo)
    print(f"CSV: {linhas_csv} | Banco: {cursor.rowcount}") 
    total_esperado += linhas_csv

conexao.commit()


total_no_banco = conexao.execute("SELECT COUNT(*) FROM precos_brutos").fetchone()[0]
print(f"Total no banco: {total_no_banco}")
print(f"Total esperado: {total_esperado}")

if total_esperado == total_no_banco:
    print("Todos os dados foram inseridos com sucesso!")
else:
    print("Há uma discrepância entre os dados esperados e os dados no banco.")

conexao.close()