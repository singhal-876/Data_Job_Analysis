/* 
NOTE: Copy and paste the absolute path of your csv file.
Example:- Change 'C:\Xtra Files\Codes\SQL\Data Analytics\csv_files\company_dim.csv' to your own absolute path
*/
COPY company_dim
FROM 'C:\Xtra Files\Codes\SQL\Data Analytics\csv_files\company_dim.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

COPY skills_dim
FROM 'C:\Xtra Files\Codes\SQL\Data Analytics\csv_files\skills_dim.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

COPY job_postings_fact
FROM 'C:\Xtra Files\Codes\SQL\Data Analytics\csv_files\job_postings_fact.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

COPY skills_job_dim
FROM 'C:\Xtra Files\Codes\SQL\Data Analytics\csv_files\skills_job_dim.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

-- To check if data is inserted or not
SELECT * FROM company_dim LIMIT 100;