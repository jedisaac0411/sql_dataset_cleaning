-- Remove duplicates
-- Standardize the Data
-- Null Values or blank values
-- Remove any columns that are irrelevant

-- duplicating the table layoffs into a new table layoffs_staging
CREATE TABLE layoffs_staging
(LIKE layoffs INCLUDING ALL);

INSERT INTO layoffs_staging
SELECT *
FROM layoffs;

--
WITH duplicate_cte AS (
    SELECT 
        ctid,
        ROW_NUMBER() OVER (
            PARTITION BY
                company,
                location,
                industry,
                total_laid_off,
                percentage_laid_off,
                date,
                stage,
                country,
                funds_raised_millions
            ORDER BY company  -- or another column to decide which one is "first"
        ) AS row_num
    FROM layoffs_staging
)
SELECT *
FROM layoffs_staging l
JOIN duplicate_cte d ON l.ctid = d.ctid
WHERE d.row_num > 1;

CREATE TABLE layoffs_staging_backup AS
SELECT * FROM layoffs_staging;


SELECT *
FROM layoffs_staging_backup

WITH duplicate_cte AS (
    SELECT 
        ctid,
        ROW_NUMBER() OVER (
            PARTITION BY
                company,
                location,
                industry,
                total_laid_off,
                percentage_laid_off,
                date,
                stage,
                country,
                funds_raised_millions
            ORDER BY company
        ) AS row_num
    FROM layoffs_staging
)
DELETE FROM layoffs_staging
USING duplicate_cte
WHERE layoffs_staging.ctid = duplicate_cte.ctid
  AND duplicate_cte.row_num > 1;

SELECT *
FROM layoffs_staging
where company = 'Casper'

SELECT *
FROM layoffs_staging
WHERE location LIKE '%sseldorf'

UPDATE layoffs_staging
SET location = 'Dusseldorf'
WHERE location LIKE '%sseldorf'

UPDATE layoffs_staging
SET location = 'Malmo'
WHERE location LIKE 'Malm%'

SELECT *
FROM layoffs_staging
WHERE location LIKE 'Malm%'

SELECT *
FROM layoffs_staging
WHERE total_laid_off IS NULL

-- Done removing duplicates

UPDATE layoffs_staging
SET company = trim(company);

SELECT DISTINCT industry
FROM layoffs_staging
ORDER BY 1;

SELECT *
FROM layoffs_staging
WHERE industry LIKE 'Crypto%'

UPDATE layoffs_staging
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

SELECT DISTINCT country, TRIM(TRAILING '.' FROM country)
FROM layoffs_staging
ORDER BY 1;

UPDATE layoffs_staging
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%';

SELECT DISTINCT country
FROM layoffs_staging
ORDER BY 1;

SELECT *
FROM layoffs_staging
WHERE industry IS NULL
OR industry = '';

SELECT *
FROM layoffs_staging
WHERE company LIKE '%Airbnb%'

UPDATE layoffs_staging
SET industry = NULL
WHERE industry = '';

SELECT t1.industry, t2.industry
FROM layoffs_staging t1
JOIN layoffs_staging t2
    ON t1.company = t2.company
WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL

UPDATE layoffs_staging t1
SET industry = t2.industry
FROM layoffs_staging t2
WHERE t1.company = t2.company
  AND t1.industry IS NULL
  AND t2.industry IS NOT NULL;

SELECT *
FROM layoffs_staging
WHERE total_laid_off IS NULL 
AND percentage_laid_off IS NULL

DELETE FROM layoffs_staging
WHERE total_laid_off IS NULL AND
percentage_laid_off IS NULL;

UPDATE layoffs
SET company = INITCAP(company);

SELECT *
FROM layoffs_staging