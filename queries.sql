-- Create database
CREATE DATABASE taxidata;

-- Create external table (yellow dataset)
CREATE EXTERNAL TABLE IF NOT EXISTS taxidata.yellow (
  vendor string,
  pickup timestamp,
  dropoff timestamp,
  count int,
  distance int,
  ratecode string,
  storeflag string,
  pulocid string,
  dolocid string,
  paytype string,
  fare decimal,
  extra decimal,
  mta_tax decimal,
  tip decimal,
  tolls decimal,
  surcharge decimal,
  total decimal
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.lazy.LazySimpleSerDe'
WITH SERDEPROPERTIES (
  'serialization.format' = ',',
  'field.delim' = ','
)
LOCATION 's3://aws-tc-largeobjects/CUR-TF-200-ACDSCI-1/Lab2/yellow/'
TBLPROPERTIES ('has_encrypted_data'='false');

-- Create January bucketed table
CREATE EXTERNAL TABLE IF NOT EXISTS taxidata.jan (
  vendor string,
  pickup timestamp,
  dropoff timestamp,
  count int,
  distance int,
  ratecode string,
  storeflag string,
  pulocid string,
  dolocid string,
  paytype string,
  fare decimal,
  extra decimal,
  mta_tax decimal,
  tip decimal,
  tolls decimal,
  surcharge decimal,
  total decimal
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.lazy.LazySimpleSerDe'
WITH SERDEPROPERTIES (
  'serialization.format' = ',',
  'field.delim' = ','
)
LOCATION 's3://aws-tc-largeobjects/CUR-TF-200-ACDSCI-1/Lab2/January2017/'
TBLPROPERTIES ('has_encrypted_data'='false');

-- Create Parquet optimized table
CREATE TABLE taxidata.creditcard
WITH (format = 'PARQUET')
AS SELECT * FROM yellow WHERE paytype = '1';

-- Performance comparison queries
SELECT sum(total), paytype FROM yellow WHERE paytype = '1' GROUP BY paytype;
SELECT sum(total), paytype FROM creditcard WHERE paytype = '1' GROUP BY paytype;

-- Create views
CREATE VIEW cctrips AS
SELECT sum(fare) AS CreditCardFares
FROM yellow
WHERE paytype = '1';

CREATE VIEW cashtrips AS
SELECT sum(fare) AS CashFares
FROM yellow
WHERE paytype = '2';

CREATE VIEW comparepay AS
WITH cc AS (
    SELECT sum(fare) AS cctotal, vendor
    FROM yellow
    WHERE paytype = '1'
    GROUP BY paytype, vendor
),
cs AS (
    SELECT sum(fare) AS cashtotal, vendor
    FROM yellow
    WHERE paytype = '2'
    GROUP BY paytype, vendor
)
SELECT cc.cctotal, cs.cashtotal
FROM cc
JOIN cs
ON cc.vendor = cs.vendor;
