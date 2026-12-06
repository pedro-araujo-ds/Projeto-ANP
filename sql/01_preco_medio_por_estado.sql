-- 1. Qual o preço médio da gasolina, do etanol e do diesel por estado?
-- Insights:
-- maior media: 7.39, DIESEL, AC 
-- menor media: 3.98, ETANOL, SP

-- consulta: 
SELECT 
    estado_sigla,
    produto,
    ROUND(AVG(CAST(REPLACE(valor_de_venda, ',', '.')AS REAL)), 2) AS media
FROM precos_brutos
WHERE produto IN ('GASOLINA', 'ETANOL', 'DIESEL') 
GROUP BY estado_sigla, produto
ORDER BY media DESC;