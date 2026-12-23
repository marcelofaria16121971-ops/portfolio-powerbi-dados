# 📊 Portfólio de Business Intelligence & Análise de Dados (Power BI, SQL e Python)

Bem-vindo ao meu portfólio prático de projetos de BI! Aqui apresento soluções desenvolvidas de ponta a ponta — desde a geração e extração de dados com **Python** e **SQL**, passando por processos de ETL no **Power Query (Linguagem M)**, modelagem dimensional (**Star Schema**), até o desenvolvimento de medidas avançadas em **DAX** e **Data Storytelling**.

---

## 1. 🚚 Painel Executivo de Logística & Entregas (OTIF)
Monitoramento de nível de serviço logístico (SLA), custos de frete e taxa de entregas perfeitas (*On-Time In-Full*).
* **Técnicas aplicadas:** ETL no Power Query, `dCalendario` dinâmica em Linguagem M, modelagem Star Schema, DAX (`CALCULATE`, `DIVIDE`) e design executivo com cores semânticas de alerta.
* **Arquivos do projeto:** Pasta [`Logística OTIF/`](Logística%20OTIF/)

![Dashboard Logística OTIF](Logística%20OTIF/dashboard_otif.png)

---

## 2. 💰 Painel Financeiro: Realizado vs. Orçado (DRE)
Análise orçamentária multipáginas comparando lançamentos diários reais com metas mensais, demonstrando desvios e evolução acumulada no ano.
* **Técnicas aplicadas:** Modelagem com múltiplas tabelas fato (`fRealizado` e `fOrcado`), inteligência de tempo (`DATESYTD`), Matriz Hierárquica de DRE, Gráfico de Cascata (*Waterfall*) e navegação entre páginas.
* **Arquivos do projeto:** Pasta [`Finanças DRE/`](Finanças%20DRE/)

![Dashboard Financeiro DRE](Finanças%20DRE/dashboard_dre.png)

---

## 3. 👥 People Analytics: Headcount, Turnover & Absenteísmo
Gestão estratégica de pessoas com histórico de 24 meses (2025–2026), acompanhando evolução do quadro ativo, rotatividade e causas de ausência.
* **Técnicas aplicadas:** Relacionamentos ativos e inativos (`USERELATIONSHIP`), cálculo temporal de *Headcount Ativo* (`VAR`, `REMOVEFILTERS`) e **Página de Tooltip Visual Personalizado**.
* **Arquivos do projeto:** Pasta [`RH People Analytics/`](RH%20People%20Analytics/)

![Dashboard RH People Analytics](RH%20People%20Analytics/dashboard_rh.png)

---

## 4. 📈 Performance Comercial & Funil de Vendas (CRM)
Análise de pipeline comercial, conversão por etapa do funil, desempenho por vendedor e origem de leads a partir de banco de dados SQL.
* **Técnicas aplicadas:** Consultas **SQL** (`INNER JOIN`, `GROUP BY`, `CASE WHEN`), cálculo de *Win Rate %*, *Ticket Médio*, Gráfico de Funil ordenado, **Parâmetros de Campo** (seletor dinâmico de métricas) e **Row-Level Security (RLS)**.

* **Arquivos do projeto:** Pastas [`Comercial CRM/`](Comercial%20CRM/) e [`SQL/`](SQL/)

![Dashboard Comercial CRM](Comercial%20CRM/dashboard_crm.png)


---

## 5. 🗄️ Projeto de SQL Avançado: Análise de Retenção, Ranking e Curva ABC (E-commerce)
Desenvolvimento de consultas analíticas complexas diretamente em banco relacional SQLite via Python/Google Colab, respondendo a perguntas estratégicas de crescimento, recorrência e concentração de receita.
* **Técnicas aplicadas:** **CTEs (`WITH`)** encadeadas, **Window Functions** de ranking (`DENSE_RANK() OVER (PARTITION BY...)`), comparação temporal (`LAG()`, `ROW_NUMBER()`), acumulados (`SUM() OVER()`), cálculo de LTV e **Curva ABC (Pareto 80/20)**.
* **Arquivos do projeto:** Script [`analise_avancada_ecommerce.sql`](SQL/analise_avancada_ecommerce.sql) e Notebook [`Projeto_SQL_Avancado_Ecommerce.ipynb`](SQL/Projeto_SQL_Avancado_Ecommerce.ipynb)

---

## 6. 🐍 Projeto de Python (EDA): Limpeza de Dados Sujos, Tratamento de Outliers & Visualização
Pipeline completo de Análise Exploratória de Dados (*Exploratory Data Analysis*) utilizando Python no Google Colab para diagnosticar, higienizar e extrair insights visuais de uma base de varejo com inconsistências reais.
* **Técnicas aplicadas:** Diagnóstico de qualidade (`info`, `isnull`, `duplicated`), padronização de strings e moedas, imputação pela mediana, detecção e remoção estatística de *outliers* via **Método IQR (Intervalo Interquartil)**, *Feature Engineering* e painel visual com **Matplotlib & Seaborn**.
* **Arquivos do projeto:** Notebook [`Projeto_Python_EDA_Varejo.ipynb`](Python%20EDA/Projeto_Python_EDA_Varejo.ipynb) e Base Limpa [`vendas_varejo_limpo.csv`](Python%20EDA/vendas_varejo_limpo.csv)

![Análise Exploratória Python EDA](Python%20EDA/eda_varejo_graficos.png)
