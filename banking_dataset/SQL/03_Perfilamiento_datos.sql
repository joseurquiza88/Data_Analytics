/*
    Paso 3: perfilar los datos de las tablas raw antes de limpiarlos.
    Este script solo consulta datos.
*/

-- raw_accounts
-- raw_branches
-- raw_cards
-- raw_customers
-- raw_loans
-- raw_merchants
-- raw_transactions

-- Usamos la base de datos banking_database.
USE [banking_database];
GO

-- ####################################################################

 -- 1. Volumen y esquema: confirma la carga y muestra los tipos físicos de las columnas de cada tabla RAW.



-- raw_accounts
SELECT
    (SELECT COUNT_BIG(*) FROM dbo.raw_accounts) AS total_filas,
    (SELECT COUNT(*) FROM sys.columns WHERE object_id = OBJECT_ID(N'dbo.raw_accounts')) AS total_columnas;

SELECT
    c.name AS columna,
    t.name AS tipo_sql,
    c.max_length AS longitud_bytes
FROM sys.columns AS c
JOIN sys.types AS t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID(N'dbo.raw_accounts')
ORDER BY c.column_id;
GO

-- raw_branches
SELECT
    (SELECT COUNT_BIG(*) FROM dbo.raw_branches) AS total_filas,
    (SELECT COUNT(*) FROM sys.columns WHERE object_id = OBJECT_ID(N'dbo.raw_branches')) AS total_columnas;

SELECT
    c.name AS columna,
    t.name AS tipo_sql,
    c.max_length AS longitud_bytes
FROM sys.columns AS c
JOIN sys.types AS t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID(N'dbo.raw_branches')
ORDER BY c.column_id;
GO

-- raw_cards
SELECT
    (SELECT COUNT_BIG(*) FROM dbo.raw_cards) AS total_filas,
    (SELECT COUNT(*) FROM sys.columns WHERE object_id = OBJECT_ID(N'dbo.raw_cards')) AS total_columnas;

SELECT
    c.name AS columna,
    t.name AS tipo_sql,
    c.max_length AS longitud_bytes
FROM sys.columns AS c
JOIN sys.types AS t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID(N'dbo.raw_cards')
ORDER BY c.column_id;
GO


-- raw_customers
SELECT
    (SELECT COUNT_BIG(*) FROM dbo.raw_customers) AS total_filas,
    (SELECT COUNT(*) FROM sys.columns WHERE object_id = OBJECT_ID(N'dbo.raw_customers')) AS total_columnas;

SELECT
    c.name AS columna,
    t.name AS tipo_sql,
    c.max_length AS longitud_bytes
FROM sys.columns AS c
JOIN sys.types AS t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID(N'dbo.raw_customers')
ORDER BY c.column_id;
GO

-- raw_loans
SELECT
    (SELECT COUNT_BIG(*) FROM dbo.raw_loans) AS total_filas,
    (SELECT COUNT(*) FROM sys.columns WHERE object_id = OBJECT_ID(N'dbo.raw_loans')) AS total_columnas;

SELECT
    c.name AS columna,
    t.name AS tipo_sql,
    c.max_length AS longitud_bytes
FROM sys.columns AS c
JOIN sys.types AS t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID(N'dbo.raw_loans')
ORDER BY c.column_id;
GO



-- raw_merchants
SELECT
    (SELECT COUNT_BIG(*) FROM dbo.raw_merchants) AS total_filas,
    (SELECT COUNT(*) FROM sys.columns WHERE object_id = OBJECT_ID(N'dbo.raw_merchants')) AS total_columnas;

SELECT
    c.name AS columna,
    t.name AS tipo_sql,
    c.max_length AS longitud_bytes
FROM sys.columns AS c
JOIN sys.types AS t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID(N'dbo.raw_merchants')
ORDER BY c.column_id;
GO


-- raw_transactions
SELECT
    (SELECT COUNT_BIG(*) FROM dbo.raw_transactions) AS total_filas,
    (SELECT COUNT(*) FROM sys.columns WHERE object_id = OBJECT_ID(N'dbo.raw_transactions')) AS total_columnas;

SELECT
    c.name AS columna,
    t.name AS tipo_sql,
    c.max_length AS longitud_bytes
FROM sys.columns AS c
JOIN sys.types AS t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID(N'dbo.raw_transactions')
ORDER BY c.column_id;
GO

-- ####################################################################
-- 2. Cardinalidad: cantidad de valores distintos por columna.
-- Se analiza cada tabla por separado, siguiendo el mismo
 --   procedimiento de perfilado del ejemplo.



-- raw_accounts
SELECT
    v.columna,
    COUNT_BIG(DISTINCT v.valor) AS total_valores_distintos
FROM dbo.raw_accounts AS r
CROSS APPLY (
    VALUES
        (N'account_id', CAST(r.account_id AS NVARCHAR(MAX))),
        (N'customer_id', CAST(r.customer_id AS NVARCHAR(MAX))),
        (N'account_type', CAST(r.account_type AS NVARCHAR(MAX))),
        (N'balance_usd', CAST(r.balance_usd AS NVARCHAR(MAX))),
        (N'open_date', CAST(r.open_date AS NVARCHAR(MAX)))
    ) AS v(columna, valor)
GROUP BY v.columna
ORDER BY v.columna;
GO

-- raw_branches
SELECT
    v.columna,
    COUNT_BIG(DISTINCT v.valor) AS total_valores_distintos
FROM dbo.raw_branches AS r
CROSS APPLY (
    VALUES
        (N'branch_id', CAST(r.branch_id AS NVARCHAR(MAX))),
        (N'branch_name', CAST(r.branch_name AS NVARCHAR(MAX))),
        (N'manager_name', CAST(r.manager_name AS NVARCHAR(MAX)))
    ) AS v(columna, valor)
GROUP BY v.columna
ORDER BY v.columna;
GO

-- raw_cards
SELECT
    v.columna,
    COUNT_BIG(DISTINCT v.valor) AS total_valores_distintos
FROM dbo.raw_cards AS r
CROSS APPLY (
    VALUES
        (N'card_id', CAST(r.card_id AS NVARCHAR(MAX))),
        (N'account_id', CAST(r.account_id AS NVARCHAR(MAX))),
        (N'card_type', CAST(r.card_type AS NVARCHAR(MAX))),
        (N'expiration_date', CAST(r.expiration_date AS NVARCHAR(MAX)))
    ) AS v(columna, valor)
GROUP BY v.columna
ORDER BY v.columna;
GO

-- raw_customers
SELECT
    v.columna,
    COUNT_BIG(DISTINCT v.valor) AS total_valores_distintos
FROM dbo.raw_customers AS r
CROSS APPLY (
    VALUES
        (N'customer_id', CAST(r.customer_id AS NVARCHAR(MAX))),
        (N'first_name', CAST(r.first_name AS NVARCHAR(MAX))),
        (N'last_name', CAST(r.last_name AS NVARCHAR(MAX))),
        (N'email', CAST(r.email AS NVARCHAR(MAX))),
        (N'city', CAST(r.city AS NVARCHAR(MAX))),
        (N'credit_score', CAST(r.credit_score AS NVARCHAR(MAX))),
        (N'created_at', CAST(r.created_at AS NVARCHAR(MAX)))
    ) AS v(columna, valor)
GROUP BY v.columna
ORDER BY v.columna;
GO

-- raw_loans
SELECT
    v.columna,
    COUNT_BIG(DISTINCT v.valor) AS total_valores_distintos
FROM dbo.raw_loans AS r
CROSS APPLY (
    VALUES
        (N'loan_id', CAST(r.loan_id AS NVARCHAR(MAX))),
        (N'customer_id', CAST(r.customer_id AS NVARCHAR(MAX))),
        (N'loan_amount', CAST(r.loan_amount AS NVARCHAR(MAX))),
        (N'interest_rate', CAST(r.interest_rate AS NVARCHAR(MAX))),
        (N'start_date', CAST(r.start_date AS NVARCHAR(MAX)))
    ) AS v(columna, valor)
GROUP BY v.columna
ORDER BY v.columna;
GO

-- raw_merchants
SELECT
    v.columna,
    COUNT_BIG(DISTINCT v.valor) AS total_valores_distintos
FROM dbo.raw_merchants AS r
CROSS APPLY (
    VALUES
        (N'merchant_id', CAST(r.merchant_id AS NVARCHAR(MAX))),
        (N'merchant_name', CAST(r.merchant_name AS NVARCHAR(MAX))),
        (N'city', CAST(r.city AS NVARCHAR(MAX)))
    ) AS v(columna, valor)
GROUP BY v.columna
ORDER BY v.columna;
GO

-- raw_transactions
SELECT
    v.columna,
    COUNT_BIG(DISTINCT v.valor) AS total_valores_distintos
FROM dbo.raw_transactions AS r
CROSS APPLY (
    VALUES
        (N'transaction_id', CAST(r.transaction_id AS NVARCHAR(MAX))),
        (N'account_id', CAST(r.account_id AS NVARCHAR(MAX))),
        (N'merchant_id', CAST(r.merchant_id AS NVARCHAR(MAX))),
        (N'amount_usd', CAST(r.amount_usd AS NVARCHAR(MAX))),
        (N'transaction_date', CAST(r.transaction_date AS NVARCHAR(MAX)))
    ) AS v(columna, valor)
GROUP BY v.columna
ORDER BY v.columna;
GO

/*
    Nota:
    COUNT_BIG(DISTINCT ...) no incluye los valores NULL.
    La cardinalidad permite observar, entre otras cosas, si las
    columnas identificadoras presentan valores distintos acordes
    con el volumen de registros y si las columnas categóricas
    tienen dominios acotados.
*/



-- ####################################################################
--   3. Calidad de carga: cuenta NULL, cadenas vacías y marcadores textuales.


-- raw_accounts
SELECT TOP 5 * FROM dbo.raw_accounts;

SELECT 'account_id' AS columna,
        COUNT(account_id) AS total_filas,
       SUM(CASE WHEN account_id IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
       SUM(CASE WHEN account_id = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
       SUM(CASE WHEN UPPER(account_id) IN ('NA', 'NONE', 'NULL') THEN 1 ELSE 0 END) AS marcadores_textuales
FROM dbo.raw_accounts

UNION ALL

SELECT 'customer_id' AS columna,
        COUNT(customer_id) AS total_filas,
       SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
       SUM(CASE WHEN customer_id = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
       SUM(CASE WHEN UPPER(customer_id) IN ('NA', 'NONE', 'NULL') THEN 1 ELSE 0 END) AS marcadores_textuales
FROM dbo.raw_accounts

UNION ALL

SELECT 'account_type' AS columna,
        COUNT(account_type) AS total_filas,
       SUM(CASE WHEN account_type IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
       SUM(CASE WHEN account_type = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
       SUM(CASE WHEN UPPER(account_type) IN ('NA', 'NONE', 'NULL') THEN 1 ELSE 0 END) AS marcadores_textuales
FROM dbo.raw_accounts

UNION ALL

SELECT 'balance_usd' AS columna,
        COUNT(balance_usd) AS total_filas,
       SUM(CASE WHEN balance_usd IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
       SUM(CASE WHEN balance_usd = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
       SUM(CASE WHEN UPPER(balance_usd) IN ('NA', 'NONE', 'NULL') THEN 1 ELSE 0 END) AS marcadores_textuales
FROM dbo.raw_accounts

UNION ALL

SELECT 'open_date' AS columna,
        COUNT(open_date) AS total_filas,
       SUM(CASE WHEN open_date IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
       SUM(CASE WHEN open_date = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
       SUM(CASE WHEN UPPER(open_date) IN ('NA', 'NONE', 'NULL') THEN 1 ELSE 0 END) AS marcadores_textuales
FROM dbo.raw_accounts

---------------------------------------------------------------- 
-- raw_branches
SELECT TOP 5 * FROM dbo.raw_branches

SELECT 'branch_id' AS columna,
        COUNT(branch_id) AS cantidad_filas,
        SUM(CASE WHEN branch_id IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN branch_id = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER (branch_id) IN ('NA', 'NONE', 'NULL') THEN 1 ELSE 0 END) AS marcadores_textuales
   FROM dbo.raw_branches

UNION ALL

SELECT 'branch_name' AS columna,
        COUNT(branch_name) AS cantidad_filas,
        SUM(CASE WHEN branch_name IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN branch_name = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER (branch_name) IN ('NA', 'NONE', 'NULL') THEN 1 ELSE 0 END) AS marcadores_textuales
   FROM dbo.raw_branches

UNION ALL

SELECT 'manager_name' AS columna,
        COUNT(manager_name) AS cantidad_filas,
        SUM(CASE WHEN manager_name IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN manager_name = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER (manager_name) IN ('NA', 'NONE', 'NULL') THEN 1 ELSE 0 END) AS marcadores_textuales
   FROM dbo.raw_branches
---------------------------------------------------------------- 
-- raw_cards

SELECT TOP 5 * FROM dbo.raw_cards;

SELECT 'card_id' AS columna,
    COUNT(card_id) AS cantidad_filas,
    SUM(CASE WHEN card_id IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
    SUM(CASE WHEN card_id = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
    SUM (CASE WHEN UPPER(card_id) IN ('NA', 'NONE', 'NULL') THEN 1 ELSE 0 END) AS marcadores_textuales

FROM dbo.raw_cards

UNION ALL

SELECT 'account_id' AS columna,
    COUNT(account_id) AS cantidad_filas,
    SUM(CASE WHEN account_id IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
    SUM(CASE WHEN account_id = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
    SUM (CASE WHEN UPPER(account_id) IN ('NA', 'NONE', 'NULL') THEN 1 ELSE 0 END) AS marcadores_textuales

FROM dbo.raw_cards
UNION ALL


SELECT 'card_type' AS columna,
    COUNT(card_type) AS cantidad_filas,
    SUM(CASE WHEN card_type IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
    SUM(CASE WHEN card_type = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
    SUM (CASE WHEN UPPER(card_type) IN ('NA', 'NONE', 'NULL') THEN 1 ELSE 0 END) AS marcadores_textuales

FROM dbo.raw_cards
UNION ALL

SELECT 'expiration_date' AS columna,
    COUNT(expiration_date) AS cantidad_filas,
    SUM(CASE WHEN expiration_date IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
    SUM(CASE WHEN expiration_date = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
    SUM (CASE WHEN UPPER(expiration_date) IN ('NA', 'NONE', 'NULL') THEN 1 ELSE 0 END) AS marcadores_textuales

FROM dbo.raw_cards

---------------------------------------------------------------- 
-- raw_customers
SELECT TOP 5 * FROM dbo.raw_customers;

SELECT 'customer_id' AS columna,
        COUNT(customer_id) AS cantidad_filas,
        SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN customer_id= ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(customer_id) IN ('NONE', 'NA' ,'NULL', 'N/A') THEN 1 ELSE 0 END) AS marcadores_textuales
FROM dbo.raw_customers

UNION ALL

SELECT 'first_name' AS columna,
        COUNT(first_name) AS cantidad_filas,
        SUM(CASE WHEN first_name IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN first_name= ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(first_name) IN ('NONE', 'NA' ,'NULL', 'N/A') THEN 1 ELSE 0 END) AS marcadores_textuales
FROM dbo.raw_customers

UNION ALL


SELECT 'last_name' AS columna,
        COUNT(last_name) AS cantidad_filas,
        SUM(CASE WHEN last_name IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN last_name= ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(last_name) IN ('NONE', 'NA' ,'NULL', 'N/A') THEN 1 ELSE 0 END) AS marcadores_textuales
FROM dbo.raw_customers

UNION ALL

SELECT 'email' AS columna,
        COUNT(email) AS cantidad_filas,
        SUM(CASE WHEN email IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN email = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(email) IN ('NONE', 'NA' ,'NULL', 'N/A') THEN 1 ELSE 0 END) AS marcadores_textuales
FROM dbo.raw_customers

UNION ALL

SELECT 'city' AS columna,
        COUNT(city) AS cantidad_filas,
        SUM(CASE WHEN city IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN city = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(city) IN ('NONE', 'NA' ,'NULL', 'N/A') THEN 1 ELSE 0 END) AS marcadores_textuales
FROM dbo.raw_customers

UNION ALL

SELECT 'credit_score' AS columna,
        COUNT(credit_score) AS cantidad_filas,
        SUM(CASE WHEN credit_score IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN credit_score = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(credit_score) IN ('NONE', 'NA' ,'NULL', 'N/A') THEN 1 ELSE 0 END) AS marcadores_textuales
FROM dbo.raw_customers

UNION ALL

SELECT 'created_at' AS columna,
        COUNT(created_at) AS cantidad_filas,
        SUM(CASE WHEN created_at IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN created_at = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(created_at) IN ('NONE', 'NA' ,'NULL', 'N/A') THEN 1 ELSE 0 END) AS marcadores_textuales
FROM dbo.raw_customers




---------------------------------------------------------------- 
-- raw_loans
SELECT TOP 5 * FROM dbo.raw_loans;

SELECT 'loan_id' AS columna,
        COUNT(loan_id) AS cantidad_filas,
        SUM(CASE WHEN loan_id IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN loan_id = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(loan_id) IN ('NULL', 'NA', 'N/A','NONE') THEN 1 ELSE 0 END)  AS marcadores_textuales

FROM dbo.raw_loans
UNION ALL
SELECT 'customer_id' AS columna,
        COUNT(customer_id) AS cantidad_filas,
        SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN customer_id = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(customer_id) IN ('NULL', 'NA', 'N/A','NONE') THEN 1 ELSE 0 END)  AS marcadores_textuales

FROM dbo.raw_loans

UNION ALL
SELECT 'loan_amount' AS columna,
        COUNT(loan_amount) AS cantidad_filas,
        SUM(CASE WHEN loan_amount IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN loan_amount = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(loan_amount) IN ('NULL', 'NA', 'N/A','NONE') THEN 1 ELSE 0 END)  AS marcadores_textuales

FROM dbo.raw_loans

UNION ALL
SELECT 'interest_rate' AS columna,
        COUNT(interest_rate) AS cantidad_filas,
        SUM(CASE WHEN interest_rate IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN interest_rate = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(interest_rate) IN ('NULL', 'NA', 'N/A','NONE') THEN 1 ELSE 0 END)  AS marcadores_textuales

FROM dbo.raw_loans

UNION ALL
SELECT 'start_date' AS columna,
        COUNT(start_date) AS cantidad_filas,
        SUM(CASE WHEN start_date IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN start_date = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(start_date) IN ('NULL', 'NA', 'N/A','NONE') THEN 1 ELSE 0 END)  AS marcadores_textuales

FROM dbo.raw_loans
---------------------------------------------------------------- 
-- raw_merchants
SELECT TOP 5 * FROM dbo.raw_merchants;

SELECT 'merchant_id' AS columna,
        COUNT(merchant_id) AS cantidad_filas,
        SUM(CASE WHEN merchant_id IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN merchant_id = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(merchant_id) IN ('NULL', 'NA', 'N/A','NONE') THEN 1 ELSE 0 END)  AS marcadores_textuales

FROM dbo.raw_merchants
UNION ALL

SELECT 'merchant_name' AS columna,
        COUNT(merchant_name) AS cantidad_filas,
        SUM(CASE WHEN merchant_name IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN merchant_name = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(merchant_name) IN ('NULL', 'NA', 'N/A','NONE') THEN 1 ELSE 0 END)  AS marcadores_textuales

FROM dbo.raw_merchants
UNION ALL

SELECT 'city' AS columna,
        COUNT(city) AS cantidad_filas,
        SUM(CASE WHEN city IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN city = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(city) IN ('NULL', 'NA', 'N/A','NONE') THEN 1 ELSE 0 END)  AS marcadores_textuales

FROM dbo.raw_merchants;


---------------------------------------------------------------- 
-- raw_transactions

SELECT TOP 5 * FROM dbo.raw_transactions;

SELECT 'transaction_id' AS columna,
        COUNT(transaction_id) AS cantidad_filas,
        SUM(CASE WHEN transaction_id IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN transaction_id = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(transaction_id) IN ('NULL', 'NA', 'N/A','NONE') THEN 1 ELSE 0 END)  AS marcadores_textuales

FROM dbo.raw_transactions
UNION ALL

SELECT 'account_id' AS columna,
        COUNT(account_id) AS cantidad_filas,
        SUM(CASE WHEN account_id IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN account_id = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(account_id) IN ('NULL', 'NA', 'N/A','NONE') THEN 1 ELSE 0 END)  AS marcadores_textuales

FROM dbo.raw_transactions
UNION ALL

SELECT 'merchant_id' AS columna,
        COUNT(merchant_id) AS cantidad_filas,
        SUM(CASE WHEN merchant_id IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN merchant_id = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(merchant_id) IN ('NULL', 'NA', 'N/A','NONE') THEN 1 ELSE 0 END)  AS marcadores_textuales

FROM dbo.raw_transactions
UNION ALL

SELECT 'amount_usd' AS columna,
        COUNT(amount_usd) AS cantidad_filas,
        SUM(CASE WHEN amount_usd IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN amount_usd = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(amount_usd) IN ('NULL', 'NA', 'N/A','NONE') THEN 1 ELSE 0 END)  AS marcadores_textuales

FROM dbo.raw_transactions
UNION ALL

SELECT 'transaction_date' AS columna,
        COUNT(transaction_date) AS cantidad_filas,
        SUM(CASE WHEN transaction_date IS NULL THEN 1 ELSE 0 END) AS cantidad_nulos,
        SUM(CASE WHEN transaction_date = ' ' THEN 1 ELSE 0 END) AS cantidad_vacios,
        SUM(CASE WHEN UPPER(transaction_date) IN ('NULL', 'NA', 'N/A','NONE') THEN 1 ELSE 0 END)  AS marcadores_textuales

FROM dbo.raw_transactions

-- ####################################################################
-- Resultado: 0 nulos SQL y 0 cadenas vacías en todas las columnas y tampoco hay marcadores textuales
GO

-- 5. Variables numéricas: detecta texto no convertible y resume mínimo, máximo y promedio.
-- Los extremos se reportan para revisión; no se eliminan durante el perfilamiento.

-- raw_accounts
SELECT TOP 5 * FROM dbo.raw_accounts;
SELECT
    MIN(TRY_CONVERT(DECIMAL(28,1), balance_usd)) AS valor_minimo,
    MAX(TRY_CONVERT(DECIMAL(28,1), balance_usd)) AS valor_maximo,
    AVG(TRY_CONVERT(DECIMAL(28,1), balance_usd)) AS valor_promedio
FROM dbo.raw_accounts;


-- raw_customers
SELECT TOP 5 * FROM dbo.raw_customers;
SELECT 
    MIN (TRY_CONVERT (DECIMAL(28,1), credit_score))  AS valor_minimo,
    MAX (TRY_CONVERT (DECIMAL(28,1), credit_score))  AS valor_maximo,
    AVG (TRY_CONVERT (DECIMAL(28,1), credit_score))  AS valor_promedio
FROM dbo.raw_customers;


-- raw_loans
SELECT TOP 5 * FROM dbo.raw_loans;
SELECT 
    MIN(TRY_CONVERT (DECIMAL(28,1), loan_amount)) AS valor_minimo,
    MAX(TRY_CONVERT (DECIMAL(28,1), loan_amount)) AS valor_maximo,
    AVG(TRY_CONVERT (DECIMAL(28,1), loan_amount)) AS valor_promedio
 FROM dbo.raw_loans;
-- raw_merchants
SELECT TOP 5 * FROM dbo.raw_merchants;
-- raw_transactions
SELECT TOP 5 * FROM dbo.raw_transactions;
SELECT 
    MIN (TRY_CONVERT (DECIMAL(28,1), amount_usd))  AS valor_minimo,
    MAX (TRY_CONVERT (DECIMAL(28,1), amount_usd))  AS valor_maximo,
    AVG (TRY_CONVERT (DECIMAL(28,1), amount_usd))  AS valor_promedio
FROM dbo.raw_transactions;


-- ####################################################################

-- 4. Fechas y horas: detecta formatos no convertibles y revisa el periodo observado.
-- El periodo va desde 2019 - 2025 pero los vencimientos van desde 2026-2032
-- Se podria revisar si todos tienen la misma cantidad de años de vencimiento
SELECT TOP 5 open_date FROM dbo.raw_accounts;
SELECT TOP 5 expiration_date FROM dbo.raw_cards;
SELECT TOP 5 start_date FROM dbo.raw_loans;
SELECT TOP 5 transaction_date FROM dbo.raw_transactions; -- hora, min y seg

-- 01/2019 - 12/2025
SELECT MIN (open_date) AS fecha_inicio,
       MAX(open_date) AS fecha_fin
FROM dbo.raw_accounts;

--01/2026 - 12/2032
SELECT MIN (expiration_date) AS fecha_inicio,
       MAX(expiration_date) AS fecha_fin
FROM dbo.raw_cards;

-- 01/2019 - 12/2025
SELECT MIN (start_date) AS fecha_inicio,
       MAX(start_date) AS fecha_fin
FROM dbo.raw_loans;

-- 01/2019 - 12/2025
SELECT MIN (transaction_date) AS fecha_inicio,
       MAX(transaction_date) AS fecha_fin
FROM dbo.raw_transactions;

-- Vemos si se puede convertir a tipo date
SELECT
    COUNT_BIG(*) AS total_filas,
    SUM(CASE  WHEN TRY_CONVERT(DATE, open_date) IS NULL THEN 1 ELSE 0 END) AS fechas_invalidas,
    MIN(TRY_CONVERT(DATE, open_date)) AS fecha_minima,
    MAX(TRY_CONVERT(DATE, open_date)) AS fecha_maxima
FROM dbo.raw_accounts;
--- 
SELECT
    COUNT_BIG(*) AS total_filas,
    SUM(CASE  WHEN TRY_CONVERT(DATE, open_date) IS NULL THEN 1 ELSE 0 END) AS fechas_invalidas,
    MIN(TRY_CONVERT(DATE, open_date)) AS fecha_minima,
    MAX(TRY_CONVERT(DATE, open_date)) AS fecha_maxima
FROM dbo.raw_accounts;

--- 
SELECT
    COUNT_BIG(*) AS total_filas,
    SUM(CASE  WHEN TRY_CONVERT(DATE, expiration_date) IS NULL THEN 1 ELSE 0 END) AS fechas_invalidas,
    MIN(TRY_CONVERT(DATE, expiration_date)) AS fecha_minima,
    MAX(TRY_CONVERT(DATE, expiration_date)) AS fecha_maxima
FROM dbo.raw_cards;

--- 
SELECT
    COUNT_BIG(*) AS total_filas,
    SUM(CASE  WHEN TRY_CONVERT(DATE, start_date) IS NULL THEN 1 ELSE 0 END) AS fechas_invalidas,
    MIN(TRY_CONVERT(DATE, start_date)) AS fecha_minima,
    MAX(TRY_CONVERT(DATE, start_date)) AS fecha_maxima
FROM dbo.raw_loans;


--- 
-- Hay algo raro porque no se tranforma
SELECT
    COUNT_BIG(*) AS total_filas,
    SUM(CASE  WHEN TRY_CONVERT(DATETIME2, transaction_date) IS NULL THEN 1 ELSE 0 END) AS fechas_invalidas,
    MIN(TRY_CONVERT(DATETIME2, transaction_date)) AS fecha_minima,
    MAX(TRY_CONVERT(DATETIME2, transaction_date)) AS fecha_maxima
FROM dbo.raw_transactions;

-- Resultado: 0 horas inválidas, 0 fechas inválidas y 0 fechas fuera del rango 2020-2024;
-- el periodo observado coincide con el indicado por la ficha del conjunto de datos.
GO

-- ####################################################################

-- 6. Rangos declarados: No hay ningun rango declarado
-- ####################################################################

-- 7. Categorías: frecuencia por valor para detectar etiquetas inesperadas.
--  Buscamos las variables categorias por cada tabla
SELECT TOP 5 account_type FROM dbo.raw_accounts;
SELECT account_type,
    COUNT (*) AS frecuencia
FROM dbo.raw_accounts
GROUP BY account_type
ORDER BY frecuencia DESC, account_type;


-- raw_branches
-- nop porque los nombres hay casi 500 datos no repetidos
SELECT TOP 5 * FROM dbo.raw_branches;

-- raw_cards

SELECT TOP 5 card_type FROM dbo.raw_cards;
SELECT card_type, COUNT(card_type) AS frecuencia
FROM dbo.raw_cards
GROUP BY card_type
ORDER BY frecuencia DESC
;
-- raw_customers
SELECT TOP 5 * FROM dbo.raw_customers;
-- Esto parece un id lo cual es raro
SELECT city, COUNT(city) AS frecuencia
FROM dbo.raw_customers
GROUP BY city
ORDER BY frecuencia DESC
-- raw_loans
SELECT TOP 5 * FROM dbo.raw_loans;
-- raw_merchants
SELECT TOP 5 * FROM dbo.raw_merchants;
SELECT city, COUNT(city) AS frecuencia
FROM dbo.raw_merchants
GROUP BY city
ORDER BY frecuencia DESC --  La ciudad que mas aparece es North Robert con 8
-- raw_transactions
SELECT TOP 5 * FROM dbo.raw_transactions;


-- ####################################################################

-- ####################################################################

-- ####################################################################
-- raw_accounts
SELECT TOP 5 * FROM dbo.raw_accounts;
-- raw_branches
SELECT TOP 5 * FROM dbo.raw_branches;
-- raw_cards
SELECT TOP 5 * FROM dbo.raw_cards;
-- raw_customers
SELECT TOP 5 * FROM dbo.raw_customers;
-- raw_loans
SELECT TOP 5 * FROM dbo.raw_loans;
-- raw_merchants
SELECT TOP 5 * FROM dbo.raw_merchants;
-- raw_transactions
SELECT TOP 5 * FROM dbo.raw_transactions;
