-- 2. O preço mudou ao longo dos meses/anos? Em qual ritmo?


-- 2.1. Média da gasolina por ano
-- Insights:
-- maior media anual: 6.56 - 2026
-- menor media anual: 5.53 - 2023
-- tendencia: 6.32 (2022) -> 5.53 (2023) -> 5.93 (2024) -> 6.25 (2025) -> 6.56 (2026).
-- O preço caiu de 2022 para 2023 e depois subiu a cada ano.
-- obs: É preciso destacar que no ano de 2026 só estão sendo considerados até então o primeiro
-- semestre, portanto, o valor da media pode estar sendo influenciado. Se desconsiderarmos o ano
-- de 2026, a maior media anual é de 2022, com 6.32.

-- consulta:
SELECT
    SUBSTR(data_da_coleta,7,4) AS ano,
    ROUND(AVG(CAST(REPLACE(valor_de_venda, ',', '.') AS REAL)), 2) AS media_gasolina
FROM precos_brutos
WHERE produto = 'GASOLINA' AND data_da_coleta <> ''
GROUP BY ano
ORDER BY ano;


-- 2.2. Média da gasolina por mês
-- Insights:
-- maior media mensal: 7.29 - 05/2022
-- menor media mensal: 4.86 - 10/2022
-- obs: Embora o preço tenha variado um pouco durante todos os anos,
-- o maior e o menor valor são do mesmo ano, o que gera alguns questionamentos
-- sobre o que aconteceu naquele ano para que tenha ocorrido uma variação
-- tão grande na media dos preços dos combustíveis.
-- obs: 10/2022 tem bem menos coletas (8849) que os outros meses (cerca de 20 mil),
-- então a media desse mês pode estar influenciada pela quantidade de coletas.
-- obs: a consulta está em ordem cronológica para dar para ver o ritmo da variação.
-- Para achar o maior e o menor, basta olhar a coluna media_gasolina.

-- consulta:
SELECT
    SUBSTR(data_da_coleta,7,4) AS ano,
    SUBSTR(data_da_coleta,4,2) AS mes,
    ROUND(AVG(CAST(REPLACE(valor_de_venda, ',', '.') AS REAL)), 2) AS media_gasolina
FROM precos_brutos
WHERE produto = 'GASOLINA' AND data_da_coleta <> ''
GROUP BY ano, mes
ORDER BY ano, mes;


-- 2.3. Média do diesel por ano
-- Insights:
-- maior media anual: 6.76 - 2026
-- menor media anual: 5.76 - 2023
-- tendencia: 6.63 (2022) -> 5.76 (2023) -> 5.97 (2024) -> 6.15 (2025) -> 6.76 (2026).
-- Mesmo padrão da gasolina: queda de 2022 para 2023 e subida a cada ano depois.
-- obs: 2026 só tem o primeiro semestre. Sem 2026, a maior media anual é 2022, com 6.63.

-- consulta:
SELECT
    SUBSTR(data_da_coleta,7,4) AS ano,
    ROUND(AVG(CAST(REPLACE(valor_de_venda, ',', '.') AS REAL)), 2) AS media_diesel
FROM precos_brutos
WHERE produto = 'DIESEL' AND data_da_coleta <> ''
GROUP BY ano
ORDER BY ano;


-- 2.4. Média do diesel por mês
-- Insights:
-- maior media mensal: 7.49 - 07/2022
-- menor media mensal: 4.98 - 07/2023
-- obs: o diesel também tem o ponto mais alto em 2022 e a queda mais forte em 2023.
-- obs: a consulta está em ordem cronológica para dar para ver o ritmo da variação.

-- consulta:
SELECT
    SUBSTR(data_da_coleta,7,4) AS ano,
    SUBSTR(data_da_coleta,4,2) AS mes,
    ROUND(AVG(CAST(REPLACE(valor_de_venda, ',', '.') AS REAL)), 2) AS media_diesel
FROM precos_brutos
WHERE produto = 'DIESEL' AND data_da_coleta <> ''
GROUP BY ano, mes
ORDER BY ano, mes;


-- 2.5. Média do etanol por ano
-- Insights:
-- maior media anual: 4.85 - 2022
-- menor media anual: 4.0 - 2023
-- tendencia: 4.85 (2022) -> 4.0 (2023) -> 4.07 (2024) -> 4.46 (2025) -> 4.71 (2026).
-- Mesmo padrão dos outros combustíveis: queda de 2022 para 2023 e subida depois.
-- obs: 2026 só tem o primeiro semestre.

-- consulta:
SELECT
    SUBSTR(data_da_coleta,7,4) AS ano,
    ROUND(AVG(CAST(REPLACE(valor_de_venda, ',', '.') AS REAL)), 2) AS media_etanol
FROM precos_brutos
WHERE produto = 'ETANOL' AND data_da_coleta <> ''
GROUP BY ano
ORDER BY ano;


-- 2.6. Média do etanol por mês
-- Insights:
-- maior media mensal: 5.6 - 05/2022
-- menor media mensal: 3.7 - 01/2024
-- obs: a menor media de 2022 é 10/2022 (3.74), o mesmo mês em que a gasolina teve a menor media.
-- obs: a consulta está em ordem cronológica para dar para ver o ritmo da variação.

-- consulta:
SELECT
    SUBSTR(data_da_coleta,7,4) AS ano,
    SUBSTR(data_da_coleta,4,2) AS mes,
    ROUND(AVG(CAST(REPLACE(valor_de_venda, ',', '.') AS REAL)), 2) AS media_etanol
FROM precos_brutos
WHERE produto = 'ETANOL' AND data_da_coleta <> ''
GROUP BY ano, mes
ORDER BY ano, mes;
