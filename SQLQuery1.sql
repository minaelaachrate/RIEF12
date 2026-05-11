
CREATE SCHEMA bronze;
GO 

CREATE SCHEMA silver;
GO 

CREATE SCHEMA gold;
GO 
--1. Bronze Layer (Ingestion des données)
create table bronze.account (
    account_number VARCHAR(50),
    account_name   VARCHAR(255),
    account_type   VARCHAR(100),
    currency       VARCHAR(10)
);

CREATE TABLE bronze.store (
    store_code VARCHAR(50),
    country    VARCHAR(100),
    region     VARCHAR(100)
);

CREATE TABLE bronze.gltransaction (
    transaction_id   VARCHAR(50),
    transaction_date VARCHAR(50),
    store_code       VARCHAR(50),
    account_number   VARCHAR(50),
    amount_local     VARCHAR(50),
    currency         VARCHAR(10),
    document_number  VARCHAR(50),
    description      VARCHAR(MAX) 
);

CREATE TABLE bronze.storemaster (
    store_code VARCHAR(50),
    store_name VARCHAR(255),
    store_type VARCHAR(50)
);



CREATE TABLE bronze.account_mapping (
    account_number VARCHAR(50),
    account_name   VARCHAR(255),
    pl_line        VARCHAR(100),
    statement_type VARCHAR(100),
    sort_order     VARCHAR(50),
    notes          VARCHAR(MAX)
);




BULK INSERT bronze.account
FROM 'C:\Users\lenovo\Desktop\datasetBrief11\account.csv'
WITH (
    FIRSTROW = 2,           
    FIELDTERMINATOR = ',',  
    ROWTERMINATOR = '\n',   
    TABLOCK                 
);

BULK INSERT bronze.store
FROM 'C:\Users\lenovo\Desktop\datasetBrief11\store.csv'
WITH (
    FIRSTROW = 2,           
    FIELDTERMINATOR = ',',  
    ROWTERMINATOR = '\n',   
    TABLOCK                 
);

BULK INSERT bronze.gltransaction
FROM 'C:\Users\lenovo\Desktop\datasetBrief11\transaction.csv'
WITH (
    FIRSTROW = 2,           
    FIELDTERMINATOR = ',',  
    ROWTERMINATOR = '\n',   
    TABLOCK                 
);

BULK INSERT bronze.storemaster
FROM 'C:\Users\lenovo\Desktop\datasetBrief11\store_master.csv'
WITH (
    FIRSTROW = 2,           
    FIELDTERMINATOR = ',',  
    ROWTERMINATOR = '\n',   
    TABLOCK                 
);
BULK INSERT bronze.account_mapping
FROM 'C:\Users\lenovo\Desktop\datasetBrief11\account_mapping.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);

select * from bronze.account;
select * from bronze.store;
select * from bronze.gltransaction;
select * from bronze.storemaster;
select * from bronze.account_mapping;

select 
sum(case when account_number is null then 1 else 0 end ) as Nulls_account_number,
sum(case when account_name is null then 1 else 0 end )as Nulls_account_name,
sum(case when account_type is null then 1 else 0 end )as Nulls_account_type,
sum(case when currency is null then 1 else 0 end ) as Nulls_currency
from bronze.account;


select 
sum(case when store_code is null then 1 else 0 end ) as Nulls_store_code ,
sum(case when country is null then 1 else 0 end ) as Nulls_country,
sum(case when region is null then 1 else 0 end ) as Nulls_region
from bronze.store;


select 
sum(case when transaction_id is null then 1 else 0 end ) as Nulls_transaction_id,
sum(case when transaction_date is null then 1 else 0 end )as Nulls_transaction_date,
sum(case when store_code is null then 1 else 0 end )as Nulls_store_code,
sum(case when account_number is null then 1 else 0 end ) as Nulls_account_number,
sum(case when amount_local is null then 1 else 0 end ) as Nulls_amount_local,
sum(case when currency is null then 1 else 0 end ) as Nulls_currency,
sum(case when document_number is null then 1 else 0 end ) as Nulls_document_number,
sum(case when description is null then 1 else 0 end ) as Nulls_description
from bronze.gltransaction;


select 
sum(case when store_code is null then 1 else 0 end ) as Nulls_store_code ,
sum(case when store_name is null then 1 else 0 end ) as Nulls_store_name,
sum(case when store_type is null then 1 else 0 end ) as Nulls_store_type
from bronze.storemaster;


select 
sum(case when account_number is null then 1 else 0 end ) as Nulls_account_number ,
sum(case when account_name is null then 1 else 0 end ) as Nulls_account_name,
sum(case when pl_line is null then 1 else 0 end ) as Nulls_pl_line ,
sum(case when statement_type is null then 1 else 0 end ) as Nulls_statement_type,
sum(case when sort_order is null then 1 else 0 end ) as Nulls_sort_order,
sum(case when notes is null then 1 else 0 end ) as Nulls_notes
from bronze.account_mapping;

select account_number ,account_name,account_type ,currency, count(*) as nb_fois 
from bronze.account
group by account_number, account_name, account_type ,currency
having  count(*)>1
 
select store_code ,country,region , count(*) as nb_fois 
from bronze.store
group by store_code, country, region 
having  count(*)>1

select transaction_id ,transaction_date,store_code ,account_number,amount_local,currency,document_number,description, count(*) as nb_fois 
from bronze.gltransaction
group by account_number, transaction_id ,transaction_date,store_code ,account_number,amount_local,currency,document_number,description
having  count(*)>1


select store_code ,store_name,store_type , count(*) as nb_fois 
from bronze.storemaster
group by store_code, store_name, store_type 
having  count(*)>1


select account_number ,account_name,pl_line ,statement_type,sort_order,notes, count(*) as nb_fois 
from bronze.account_mapping
group by account_number, account_name ,pl_line,statement_type ,sort_order,notes
having  count(*)>1
 


select account_number ,count(*) as nb_fois 
from bronze.account
group by account_number
having  count(*)>1
 
select store_code  , count(*) as nb_fois 
from bronze.store
group by store_code
having  count(*)>1

select transaction_id , count(*) as nb_fois 
from bronze.gltransaction
group by  transaction_id 
having  count(*)>1


select store_code  , count(*) as nb_fois 
from bronze.storemaster
group by store_code
having  count(*)>1


select account_number , count(*) as nb_fois 
from bronze.account_mapping
group by account_number
having  count(*)>1



select 
sum (case when  len(account_number) <>len(trim(account_number)) then 1 else 0 end ) as Espaces_AccountNumber,
sum (case when  len(account_name) <>len(trim(account_name)) then 1 else 0 end ) as Espaces_AccountName,
sum (case when  len(account_type) <>len(trim(account_type)) then 1 else 0 end ) as Espaces_AccountType,
sum (case when  len(currency) <>len(trim(currency) )then 1 else 0 end ) as Espaces_Currency
from bronze.account


select 
sum (case when  len(store_code) <>len(trim(store_code)) then 1 else 0 end ) as Espaces_store_code,
sum (case when  len(country) <>len(trim(country)) then 1 else 0 end ) as Espaces_country,
sum (case when  len(region) <>len(trim(region)) then 1 else 0 end ) as Espaces_region
from bronze.store

select 
sum (case when  len(transaction_id) <>len(trim(transaction_id)) then 1 else 0 end ) as Espaces_transaction_id,
sum (case when  len(transaction_date) <>len(trim(transaction_date)) then 1 else 0 end ) as Espaces_transaction_date,
sum (case when  len(store_code) <>len(trim(store_code)) then 1 else 0 end ) as Espaces_store_code,
sum (case when  len(account_number) <>len(trim(account_number)) then 1 else 0 end ) as Espaces_account_number,
sum (case when  len(amount_local) <>len(trim(amount_local)) then 1 else 0 end ) as Espaces_amount_local,
sum (case when  len(currency) <>len(trim(currency)) then 1 else 0 end ) as Espaces_currency,
sum (case when  len(document_number) <>len(trim(document_number)) then 1 else 0 end ) as Espaces_document_number,
sum (case when  len(description) <>len(trim(description)) then 1 else 0 end ) as Espaces_description
from bronze.gltransaction

select 
sum (case when  len(store_code) <>len(trim(store_code)) then 1 else 0 end ) as Espaces_store_code,
sum (case when  len(store_name) <>len(trim(store_name)) then 1 else 0 end ) as Espaces_store_name,
sum (case when  len(store_type) <>len(trim(store_type)) then 1 else 0 end ) as Espaces_store_type
from bronze.storemaster



select 
sum (case when  len(account_number) <>len(trim(account_number)) then 1 else 0 end ) as Espaces_AccountNumber,
sum (case when  len(account_name) <>len(trim(account_name)) then 1 else 0 end ) as Espaces_AccountName,
sum (case when  len(pl_line) <>len(trim(pl_line)) then 1 else 0 end ) as Espaces_pl_line,
sum (case when  len(statement_type) <>len(trim(statement_type) )then 1 else 0 end ) as Espaces_statement_type,
sum (case when  len(sort_order) <>len(trim(sort_order) )then 1 else 0 end ) as Espaces_sort_order,
sum (case when  len(notes) <>len(trim(notes) )then 1 else 0 end ) as Espaces_notes
from bronze.account_mapping


 --2. Silver Layer (Nettoyage des données)
drop table silver.account;
create table silver.account (
    account_number VARCHAR(50),
    account_name   VARCHAR(255),
    account_type   VARCHAR(100),
    currency       VARCHAR(10)
);
drop table silver.store;
CREATE TABLE silver.store (
    store_code VARCHAR(50),
    country    VARCHAR(100),
    region     VARCHAR(100)
);
drop table silver.gltransaction;
CREATE TABLE silver.gltransaction (
    transaction_id   VARCHAR(50),
    transaction_date date,
    store_code       VARCHAR(50),
    account_number   VARCHAR(50),
    amount_local     float,
    currency         VARCHAR(10),
    document_number  VARCHAR(50),
    description      VARCHAR(MAX) 
);
drop table silver.storemaster
CREATE TABLE silver.storemaster (
    store_code VARCHAR(50),
    store_name VARCHAR(255),
    store_type VARCHAR(50)
);
drop table silver.account_mapping
CREATE TABLE silver.account_mapping (
    account_number VARCHAR(50),
    account_name   VARCHAR(255),
    pl_line        VARCHAR(100),
    statement_type VARCHAR(100),
    sort_order     VARCHAR(50),
    notes          VARCHAR(MAX)
);

insert into silver.account (account_number,account_name,account_type,currency) 
select 
account_number,
account_name,
account_type,
currency 
from bronze.account
select * from silver.account


insert into silver.store(store_code,country,region)
select store_code,country,region from bronze.store
select * from silver.store

insert into silver.gltransaction( transaction_id ,transaction_date,store_code ,account_number,amount_local,currency,document_number,description)
select transaction_id ,
CAST(transaction_date as date),
store_code ,account_number,CAST(amount_local as float),currency,document_number,description from bronze.gltransaction
select * from silver.gltransaction


insert into silver.storemaster (store_code ,store_name,store_type)
select store_code ,store_name,store_type from bronze.storemaster
select * from silver.storemaster


insert into silver.account_mapping (
    account_number,
    account_name,
    pl_line,
    statement_type,
    sort_order,
    notes
)
SELECT 
   account_number,
    account_name,
    CASE 
        WHEN pl_line IN ('P L', 'P&L') THEN 'P&L'
        WHEN pl_line IS NULL THEN 'UNKNOWN'
        ELSE pl_line
    END,
    CASE 
        WHEN statement_type IS NULL THEN 'UNKNOWN'
        ELSE statement_type
    END,
    CASE 
        WHEN TRY_CAST(sort_order AS FLOAT) IS NOT NULL THEN CAST(sort_order AS FLOAT)
        ELSE NULL
    END
   ,
     CASE 
        WHEN notes IS NULL THEN 'UNKNOWN'
        ELSE notes
    END
from bronze.account_mapping;
select * from silver.account_mapping
where not (account_number=5100 and sort_order=35.0)
;



 --2. 3. Gold Layer (Modèle analytique)


 drop view gold.dimstore ;
 drop view gold.dimaccount ;
 drop view gold.fact_gl;

 create view gold.dimstore  as 
 select 
 ss.store_code ,ssm.store_name,ssm.store_type,ss.country,ss.region
 from silver.store ss
 left join  silver.storemaster ssm on ss.store_code=ssm.store_code;
 create view gold.dimaccount as 
 select 
 ac.account_number,
 ac.account_name,
 ac.account_type,
 ac.currency,
 acm.pl_line,
 acm.statement_type,
 acm.sort_order,
 acm.notes
 from silver.account ac 
 left join silver.account_mapping acm on ac.account_number=acm.account_number;
 create view gold.fact_gl as 
  select 
   acc.account_number,
  acc.account_name,
  acc.account_type,
  acc.currency,
  acc.pl_line,
  acc.statement_type,
  acc.sort_order,
  acc.notes,
  sto.store_code ,
  sto.store_name,
  sto.store_type,
  sto.country,
  sto.region,
  gl.transaction_id ,
  gl.transaction_date,
  gl.amount_local,
  gl.document_number,
  gl.description
  from silver.gltransaction gl 
  left join gold.dimaccount acc on acc.account_number= gl.account_number
  left join gold.dimstore sto on sto.store_code= gl.store_code;

 select * from silver.gltransaction
 select * from gold.dimaccount
 select * from gold.dimstore
 
 --chcke les doublon dans dim store 
 select * from gold.dimstore;
 SELECT 
    store_code,
    store_name,
    store_type,
    country,
    region,
    COUNT(*) AS nb_fois
FROM gold.dimstore
GROUP BY 
    store_code,
    store_name,
    store_type,
    country,
    region
HAVING COUNT(*) > 1;

  --chcke les doublon dans dim account
  select * from gold.dimaccount;
  SELECT 
    account_number,
    account_name,
    account_type,
    currency,
    pl_line,
    statement_type,
    sort_order,
    notes,
    COUNT(*) AS nb_fois
FROM gold.dimaccount
GROUP BY 
    account_number,
    account_name,
    account_type,
    currency,
    pl_line,
    statement_type,
    sort_order,
    notes
HAVING COUNT(*) > 1;


 --chcke les doublon dans fact_gl 
  select * from gold.fact_gl;
  SELECT 
    account_number,
    account_name,
    account_type,
    currency,
    pl_line,
    statement_type,
    sort_order,
    notes,
    store_code,
    store_name,
    store_type,
    country,
    region,
    transaction_id,
    transaction_date,
    amount_local,
    document_number,
    description,
    COUNT(*) AS nb_fois
FROM gold.fact_gl
GROUP BY 
    account_number,
    account_name,
    account_type,
    currency,
    pl_line,
    statement_type,
    sort_order,
    notes,
    store_code,
    store_name,
    store_type,
    country,
    region,
    transaction_id,
    transaction_date,
    amount_local,
    document_number,
    description
HAVING COUNT(*) > 1;

select * from gold.fact_gl


SELECT *
FROM gold.fact_gl
WHERE transaction_id IS NULL
   OR account_number IS NULL
   OR store_code IS NULL;

SELECT 
transaction_id,
COUNT(*) AS nb_fois
FROM gold.fact_gl
GROUP BY transaction_id
HAVING COUNT(*) > 1;

SELECT 
account_number,
COUNT(*) AS nb_fois
FROM gold.dimaccount
GROUP BY account_number
HAVING COUNT(*) > 1;


SELECT 
store_code,
COUNT(*) AS nb_fois
FROM gold.dimstore
GROUP BY store_code
HAVING COUNT(*) > 1;
  