-- Importing the csv files into the database

CREATE TABLE layoffs (
    company VARCHAR(20),
    location VARCHAR(50),
    industry VARCHAR(20),
    total_laid_off FLOAT,
    percentage_laid_off FLOAT,
    date date,
    stage VARCHAR(20),
    country VARCHAR(50),
    funds_raised_millions FLOAT
);

ALTER TABLE layoffs
ALTER column company type varchar(100);

ALTER TABLE public.layoffs OWNER to postgres;

COPY public.layoffs
FROM 'D:\Jed_Folder\Education\sql_dataset_cleaning\resources\layoffs.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ',',
    ENCODING 'UTF8',
    NULL 'NULL'
);

