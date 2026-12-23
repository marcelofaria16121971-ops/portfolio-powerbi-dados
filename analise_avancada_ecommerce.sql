-- PROJETO SQL AVANÇADO: ANÁLISE DE E-COMMERCE (CTEs, Window Functions, Ranking e Curva ABC)

-- 1. EVOLUÇÃO MENSAL, CRESCIMENTO MoM (%) E ACUMULADO YTD

WITH faturamento_mensal AS (
    SELECT 
        strftime('%Y-%m', data_pedido) AS ano_mes,
        COUNT(DISTINCT id_pedido) AS total_pedidos,
        ROUND(SUM(valor_total), 2) AS receita_mes
    FROM pedidos
    WHERE status = 'Concluído'
    GROUP BY 1
)
SELECT 
    ano_mes,
    total_pedidos,
    receita_mes,
    LAG(receita_mes) OVER (ORDER BY ano_mes) AS receita_mes_anterior,
    ROUND(
        ((receita_mes - LAG(receita_mes) OVER (ORDER BY ano_mes)) / 
        LAG(receita_mes) OVER (ORDER BY ano_mes)) * 100, 
    2) AS crescimento_mom_pct,
    ROUND(SUM(receita_mes) OVER (ORDER BY ano_mes), 2) AS receita_acumulada_ytd
FROM faturamento_mensal
ORDER BY ano_mes;


-- 2. RANKING POR CATEGORIA (DENSE_RANK) E PARTICIPAÇÃO (% SHARE)

WITH vendas_produto AS (
    SELECT 
        pr.categoria,
        pr.nome_produto,
        SUM(pe.quantidade) AS unidades_vendidas,
        ROUND(SUM(pe.valor_total), 2) AS receita_produto
    FROM pedidos pe
    INNER JOIN produtos pr ON pe.id_produto = pr.id_produto
    WHERE pe.status = 'Concluído'
    GROUP BY pr.categoria, pr.nome_produto
)
SELECT 
    categoria,
    DENSE_RANK() OVER (PARTITION BY categoria ORDER BY receita_produto DESC) AS ranking_na_categoria,
    nome_produto,
    unidades_vendidas,
    receita_produto,
    ROUND(
        (receita_produto / SUM(receita_produto) OVER (PARTITION BY categoria)) * 100, 
    2) AS share_na_categoria_pct,
    ROUND(
        (receita_produto / SUM(receita_produto) OVER ()) * 100, 
    2) AS share_total_empresa_pct
FROM vendas_produto
ORDER BY categoria, ranking_na_categoria;


-- 3. RECORRÊNCIA, TEMPO ENTRE COMPRAS (LAG) E LTV POR SEGMENTO

WITH compras_ordenadas AS (
    SELECT 
        c.id_cliente,
        c.nome_cliente,
        c.segmento,
        p.id_pedido,
        p.data_pedido,
        p.valor_total,
        ROW_NUMBER() OVER (PARTITION BY c.id_cliente ORDER BY p.data_pedido) AS num_compra,
        LAG(p.data_pedido) OVER (PARTITION BY c.id_cliente ORDER BY p.data_pedido) AS data_compra_anterior
    FROM pedidos p
    INNER JOIN clientes c ON p.id_cliente = c.id_cliente
    WHERE p.status = 'Concluído'
)
SELECT 
    segmento,
    COUNT(DISTINCT id_cliente) AS clientes_ativos,
    COUNT(id_pedido) AS total_pedidos,
    ROUND(AVG(julianday(data_pedido) - julianday(data_compra_anterior)), 1) AS media_dias_entre_compras,
    ROUND(SUM(valor_total) / COUNT(DISTINCT id_cliente), 2) AS ltv_medio_por_cliente
FROM compras_ordenadas
GROUP BY segmento
ORDER BY ltv_medio_por_cliente DESC;


-- 4. CLASSIFICAÇÃO CURVA ABC DE CLIENTES (PARETO 80/20)

WITH receita_clientes AS (
    SELECT 
        c.id_cliente,
        c.nome_cliente,
        c.estado,
        c.segmento,
        ROUND(SUM(p.valor_total), 2) AS receita_total
    FROM pedidos p
    INNER JOIN clientes c ON p.id_cliente = c.id_cliente
    WHERE p.status = 'Concluído'
    GROUP BY 1, 2, 3, 4
),
acumulado_clientes AS (
    SELECT 
        *,
        ROUND(SUM(receita_total) OVER (ORDER BY receita_total DESC), 2) AS receita_acumulada,
        ROUND(SUM(receita_total) OVER (), 2) AS receita_geral
    FROM receita_clientes
)
SELECT 
    id_cliente,
    nome_cliente,
    estado,
    segmento,
    receita_total,
    ROUND((receita_acumulada / receita_geral) * 100, 2) AS pct_acumulado,
    CASE 
        WHEN (receita_acumulada / receita_geral) <= 0.80 THEN 'Classe A (Top 80% Receita)'
        WHEN (receita_acumulada / receita_geral) <= 0.95 THEN 'Classe B (15% Receita)'
        ELSE 'Classe C (5% Receita)'
    END AS curva_abc
FROM acumulado_clientes
ORDER BY receita_total DESC
LIMIT 15;

