COPY campaigns
FROM 'C:\Users\msz93\Desktop\Postgresql\E-commerce dataset\data\campaigns.csv'
DELIMITER ','
CSV HEADER;

COPY customers
FROM 'C:\Users\msz93\Desktop\Postgresql\E-commerce dataset\data\customers.csv'
DELIMITER ','
CSV HEADER;

COPY events
FROM 'C:\Users\msz93\Desktop\Postgresql\E-commerce dataset\data\events.csv'
DELIMITER ','
CSV HEADER;

COPY products
FROM 'C:\Users\msz93\Desktop\Postgresql\E-commerce dataset\data\products.csv'
DELIMITER ','
CSV HEADER;

COPY transactions
FROM 'C:\Users\msz93\Desktop\Postgresql\E-commerce dataset\data\transactions.csv'
DELIMITER ','
CSV HEADER;

