

-- Paso 02 crear las tablas raw para carcar los csv originales

-- Usar la base de datos generada

USE [banking_database]
GO

-- Subimos las 6 tablas

-- 01. accounts ---
IF OBJECT_ID(N'dbo.raw_accounts', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.raw_accounts
    (
    account_id      NVARCHAR(100) NULL, --  se permite el null
    customer_id     NVARCHAR(100) NULL,
    account_type    NVARCHAR(50) NULL,
    balance_usd     NVARCHAR(50) NULL,
    open_date   NVARCHAR(20) NULL
    );

END;
GO


-- 02. branches ---
IF OBJECT_ID(N'dbo.raw_branches', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.raw_branches  (
    branch_id       NVARCHAR(100) NULL, --  se permite el null	
    branch_name	    NVARCHAR(100) NULL, 
    manager_name    NVARCHAR(100) NULL 
    );
END;
GO



-- 03. cards ---
IF OBJECT_ID(N'dbo.raw_cards', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.raw_cards
    (card_id            NVARCHAR(100) NULL, --  se permite el null	
    account_id          NVARCHAR(100) NULL, 
    card_type	        NVARCHAR(30) NULL, 
    expiration_date     NVARCHAR(20) NULL
    );

END;
GO




-- 04. customers ---
IF OBJECT_ID(N'dbo.raw_customers', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.raw_customers
    (customer_id    NVARCHAR(100) NULL, --  se permite el null	
    first_name      NVARCHAR(50) NULL,
    last_name       NVARCHAR(50) NULL,
    email           NVARCHAR(50) NULL,
    city            NVARCHAR(100) NULL,
    credit_score    NVARCHAR(50) NULL,
    created_at      NVARCHAR(20) NULL);

END;
GO



-- 05. Loans ---
IF OBJECT_ID(N'dbo.raw_loans', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.raw_loans
    (loan_id	    NVARCHAR(100) NULL, --  se permite el null	
    customer_id     NVARCHAR(100) NULL, 
    loan_amount     NVARCHAR(100) NULL,
    interest_rate   NVARCHAR(100) NULL, 	
    start_date      NVARCHAR(100) NULL 	

    );

END;
GO


-- 06. merchants ---
IF OBJECT_ID(N'dbo.raw_merchants', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.raw_merchants
    ( merchant_id	NVARCHAR(100) NULL, --  se permite el null	
    merchant_name	 NVARCHAR(100) NULL, 
    city NVARCHAR(100) NULL 
    );

END;
GO

-- 07. transaction ---
IF OBJECT_ID(N'dbo.raw_transactions', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.raw_transactions
    ( transaction_id    NVARCHAR(100) NULL, 
    account_id          NVARCHAR(100) NULL, 
    merchant_id         NVARCHAR(100) NULL, 
    amount_usd          NVARCHAR(100) NULL, 
    transaction_date    NVARCHAR(100) NULL --  se permite el null	
    
    );

END;
GO
-----------------------------------------------------------------
-- Cargar la info de los csv
-- Evita duplicar filas si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.raw_accounts)
    THROW 50001, 'La tabla dbo.raw_accounts ya contiene datos. No se realizó otra carga.', 1;
GO

BULK INSERT dbo.raw_accounts
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\banking_dataset\data\csv\accounts.csv'
WITH 
(
    FORMAT = 'CSV',        
    FIRSTROW = 2,           -- Salta los encabezados del CSV
    FIELDTERMINATOR = ',',  -- Cambia por ';' si tu Excel lo guardó con punto y coma
    ROWTERMINATOR = '0x0a',  -- Obliga a Windows a leer el salto de línea de Kaggle
    CODEPAGE = '65001',     -- Codificación UTF-8 para evitar errores con caracteres raros
    FIELDQUOTE = '"',
    TABLOCK
);

------------------------ branches

IF EXISTS (SELECT 1 FROM dbo.raw_branches)
    THROW 50001, 'La tabla dbo.raw_branches ya contiene datos. No se realizó otra carga.', 1;
GO

BULK INSERT dbo.raw_branches
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\banking_dataset\data\csv\branches.csv'
WITH 
(
    FORMAT = 'CSV',        
    FIRSTROW = 2,           -- Salta los encabezados del CSV
    FIELDTERMINATOR = ',',  -- Cambia por ';' si tu Excel lo guardó con punto y coma
    ROWTERMINATOR = '0x0a',  -- Obliga a Windows a leer el salto de línea de Kaggle
    CODEPAGE = '65001',     -- Codificación UTF-8 para evitar errores con caracteres raros
    FIELDQUOTE = '"',
    TABLOCK
);


------------------------ cards

IF EXISTS (SELECT 1 FROM dbo.raw_cards)
    THROW 50001, 'La tabla dbo.raw_cards ya contiene datos. No se realizó otra carga.', 1;
GO

BULK INSERT dbo.raw_cards
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\banking_dataset\data\csv\cards.csv'
WITH 
(
    FORMAT = 'CSV',        
    FIRSTROW = 2,           -- Salta los encabezados del CSV
    FIELDTERMINATOR = ',',  -- Cambia por ';' si tu Excel lo guardó con punto y coma
    ROWTERMINATOR = '0x0a',  -- Obliga a Windows a leer el salto de línea de Kaggle
    CODEPAGE = '65001',     -- Codificación UTF-8 para evitar errores con caracteres raros
    FIELDQUOTE = '"',
    TABLOCK
);


------------------------ customers
DROP TABLE dbo.raw_customers;
SELECT TOP 5 * FROM dbo.raw_customers
IF EXISTS (SELECT 1 FROM dbo.raw_customers)
    THROW 50001, 'La tabla dbo.raw_customers ya contiene datos. No se realizó otra carga.', 1;
GO

BULK INSERT dbo.raw_customers
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\banking_dataset\data\csv\customers.csv'
WITH 
(
    FORMAT = 'CSV',        
    FIRSTROW = 2,           -- Salta los encabezados del CSV
    FIELDTERMINATOR = ',',  -- Cambia por ';' si tu Excel lo guardó con punto y coma
    ROWTERMINATOR = '0x0a',  -- Obliga a Windows a leer el salto de línea de Kaggle
    CODEPAGE = '65001',     -- Codificación UTF-8 para evitar errores con caracteres raros
    FIELDQUOTE = '"',
    TABLOCK
);


------------------------ loans

IF EXISTS (SELECT 1 FROM dbo.raw_loans)
    THROW 50001, 'La tabla dbo.raw_loans ya contiene datos. No se realizó otra carga.', 1;
GO

BULK INSERT dbo.raw_loans
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\banking_dataset\data\csv\loans.csv'
WITH 
(
    FORMAT = 'CSV',        
    FIRSTROW = 2,           -- Salta los encabezados del CSV
    FIELDTERMINATOR = ',',  -- Cambia por ';' si tu Excel lo guardó con punto y coma
    ROWTERMINATOR = '0x0a',  -- Obliga a Windows a leer el salto de línea de Kaggle
    CODEPAGE = '65001',     -- Codificación UTF-8 para evitar errores con caracteres raros
    FIELDQUOTE = '"',
    TABLOCK
);


------------------------ merchants

IF EXISTS (SELECT 1 FROM dbo.raw_merchants)
    THROW 50001, 'La tabla dbo.raw_merchantsya contiene datos. No se realizó otra carga.', 1;
GO

BULK INSERT dbo.raw_merchants
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\banking_dataset\data\csv\merchants.csv'
WITH 
(
    FORMAT = 'CSV',        
    FIRSTROW = 2,           -- Salta los encabezados del CSV
    FIELDTERMINATOR = ',',  -- Cambia por ';' si tu Excel lo guardó con punto y coma
    ROWTERMINATOR = '0x0a',  -- Obliga a Windows a leer el salto de línea de Kaggle
    CODEPAGE = '65001',     -- Codificación UTF-8 para evitar errores con caracteres raros
    FIELDQUOTE = '"',
    TABLOCK
);



------------------------ transactions

IF EXISTS (SELECT 1 FROM dbo.raw_transactions)
    THROW 50001, 'La tabla dbo.raw_transactions ya contiene datos. No se realizó otra carga.', 1;
GO

BULK INSERT dbo.raw_transactions
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\banking_dataset\data\csv\transactions.csv'
WITH 
(
    FORMAT = 'CSV',        
    FIRSTROW = 2,           -- Salta los encabezados del CSV
    FIELDTERMINATOR = ',',  -- Cambia por ';' si tu Excel lo guardó con punto y coma
    ROWTERMINATOR = '0x0a',  -- Obliga a Windows a leer el salto de línea de Kaggle
    CODEPAGE = '65001',     -- Codificación UTF-8 para evitar errores con caracteres raros
    FIELDQUOTE = '"',
    TABLOCK
);

-----------------------------------------------------------------
-- Confirma la cantidad cargada.
-- devuelve el número de elementos de un grupo
SELECT COUNT(*) AS filas_cargadas
FROM dbo.raw_accounts;
GO

SELECT COUNT(*)AS filas_cargadas
FROM dbo.raw_branches;
GO

SELECT COUNT(*)AS filas_cargadas
FROM dbo.raw_cards;
GO

SELECT COUNT(*)AS filas_cargadas
FROM dbo.raw_customers;
GO

SELECT COUNT(*) AS filas_cargadas
FROM dbo.raw_loans;

SELECT COUNT(*) AS filas_cargadas
FROM dbo.raw_merchants;


SELECT COUNT(*) AS filas_cargadas
FROM dbo.raw_transactions;
-----------------------------------------------------------------
-- Primer configuracion sacamos los espacios en todas las variables

------------------------ raw_accounts
UPDATE dbo.raw_accounts SET
    account_id      = LTRIM(RTRIM(account_id)),
    customer_id     = LTRIM(RTRIM(customer_id)),
    account_type    = LTRIM(RTRIM(account_type)),
    balance_usd     = LTRIM(RTRIM(balance_usd)),
    open_date       = LTRIM(RTRIM(open_date));
    
GO
------------------------ branches
UPDATE dbo.raw_branches SET
    branch_id       = LTRIM(RTRIM(branch_id)),
    branch_name	    = LTRIM(RTRIM(branch_name)), 
    manager_name    = LTRIM(RTRIM(manager_name));
GO

------------------------ raw_cards
UPDATE dbo.raw_cards SET
    card_id            = LTRIM(RTRIM(card_id)),	
    account_id         = LTRIM(RTRIM(account_id)),	
    card_type	       = LTRIM(RTRIM(card_type)),	
    expiration_date    = LTRIM(RTRIM(expiration_date));

GO


------------------------ raw_customers
UPDATE dbo.raw_customers SET
    customer_id     = LTRIM(RTRIM(customer_id)),
    first_name      = LTRIM(RTRIM(customer_id)),
    last_name       = LTRIM(RTRIM(customer_id)),
    email           = LTRIM(RTRIM(customer_id)),
    city            = LTRIM(RTRIM(customer_id)),
    credit_score    = LTRIM(RTRIM(customer_id)),
    created_at      = LTRIM(RTRIM(customer_id));
GO


------------------------ raw_loans
UPDATE  dbo.raw_loans SET
    loan_id	        = LTRIM(RTRIM(loan_id)),
    customer_id     = LTRIM(RTRIM(customer_id)),
    loan_amount     = LTRIM(RTRIM(loan_amount)),
    interest_rate   = LTRIM(RTRIM(interest_rate)), 	
    start_date      = LTRIM(RTRIM(start_date));

GO


------------------------ raw_transactions
UPDATE  dbo.raw_transactions SET
    transaction_id	   = LTRIM(RTRIM(transaction_id)),
    account_id         = LTRIM(RTRIM(account_id)),
    merchant_id        = LTRIM(RTRIM(merchant_id)),
    amount_usd         = LTRIM(RTRIM(amount_usd)), 	
    transaction_date   = LTRIM(RTRIM(transaction_date));


SELECT TOP 10 * FROM dbo.raw_transactions;
