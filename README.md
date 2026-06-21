# Data_Job_Analysis

A data analysis project using SQL and PostgreSQL to explore top-paying data analyst jobs, high-demand skills, and optimal skills for career growth.

---

## Table of Contents

- [Introduction](#introduction)
- [Background](#background)
- [Technologies Used](#technologies-used)
- [Project Files](#project-files)
- [Getting Started](#getting-started)
  - [Download and extract the `.rar` file](#1-download-and-extract-the-rar-file)
  - [Get the files](#2-get-the-files)
  - [Create the database](#3-create-the-database)
  - [Create the tables](#4-create-the-tables)
  - [Load the CSV data into PostgreSQL](#5-load-the-csv-data-into-postgresql)
  - [Connect PostgreSQL in VS Code using SQLTools](#6-connect-postgresql-in-vs-code-using-sqltools)
- [The Analysis](#the-analysis)
  - [Top Paying Data Analyst Jobs](#1-top-paying-data-analyst-jobs)
  - [Skills for Top Paying Jobs](#2-skills-for-top-paying-jobs)
  - [In-Demand Skills for Data Analysts](#3-in-demand-skills-for-data-analysts)
  - [Skills Based on Salary](#4-skills-based-on-salary)
  - [Most Optimal Skills to Learn](#5-most-optimal-skills-to-learn)
- [What I Learned](#what-i-learned)
- [Conclusions](#conclusions)
  - [SQL Scripts](#sql-scripts)
  - [Example Workflow](#example-workflow)
  - [Key Insights](#key-insights)
  - [Closing Thoughts](#closing-thoughts)
- [Contributing](#contributing)
- [Future Improvements](#future-improvements)
- [Author](#author)
  - [Abhinav Singhal](#abhinav-singhal)
  - [Tech Stack](#tech-stack)
  - [Other Projects](#other-projects)
  - [Acknowledgments](#acknowledgments)

---

# Introduction
📊 Dive into the data job market! Focusing on data analyst roles, this project explores 💰 top-paying jobs, 🔥 in-demand skills, and 📈 where high demand meets high salary in data analytics.

🔍 SQL queries? Check them out here: [project_sql folder](/project_sql/)

---

# Background
Driven by a quest to navigate the data analyst job market more effectively, this project was born from a desire to pinpoint top-paid and in-demand skills, streamlining others work to find optimal jobs.

### The questions I wanted to answer through my SQL queries were:

1. What are the top-paying data analyst jobs?
2. What skills are required for these top-paying jobs?
3. What skills are most in demand for data analysts?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn?

---

# Repository Structure

```bash
Data_Job_Analysis/
├── assets/
│   ├── 1_top_paying_roles.png
│   └── 2_top_paying_roles_skills.png
├── sql_load/
│   ├── 1_create_database.sql
│   ├── 2_create_tables.sql
│   ├── 3_modify_tables.sql
├── project_sql/
│   ├── 1_top_paying_jobs.sql
│   ├── 2_top_paying_jobs_skills.sql
│   ├── 3_top_demanded_skills.sql
│   ├── 4_top_paying_skills.sql
│   └── 5_optimal_skills.sql
├── .gitignore
├── csv_files.rar
└── README.md
```

---

# Technologies Used
For my deep dive into the data analyst job market, I harnessed the power of several key tools:

- **SQL:** The backbone of my analysis, allowing me to query the database and unearth critical insights.
- **PostgreSQL:** The chosen database management system, ideal for handling the job posting data.
- **Visual Studio Code:** My go-to for database management and executing SQL queries.
- **SQLTools VS Code extension:** A VS Code extension that lets you connect to PostgreSQL and execute SQL queries directly inside the editor.
- **Git & GitHub:** Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and project tracking.
- **WinRAR / 7-Zip:** Used to extract the compressed dataset files.

---

# Project Files

### CSV files
The dataset files are compressed in a `.rar` archive to keep the repository lightweight.

After extracting the archive, the CSV files should be placed inside the `csv_files/` folder:

- `company_dim.csv`
- `job_postings_fact.csv`
- `skills_dim.csv`
- `skills_job_dim.csv`

### SQL files
The SQL scripts used in this project are:

- `1_create_database.sql`
- `2_create_tables.sql`
- `3_modify_tables.sql`
- `1_top_paying_jobs.sql`
- `2_top_paying_jobs_skills.sql`
- `3_top_demanded_skills.sql`
- `4_top_paying_skills.sql`
- `5_optimal_skills.sql`

---

# Getting Started

Follow these steps to set up and run the project on your system.

### 1. Download and extract the `.rar` file

1. Download the `.rar` file from the repository.
2. Install an extractor such as **WinRAR** or **7-Zip**.
3. Right-click the `.rar` file and choose:
   - **Extract Here**, or
   - **Extract to `csv_files/`**

After extraction, your folder structure should look like this:

```bash
Data_Job_Analysis/
├── assets/
│   ├── 1_top_paying_roles.png
│   └── 2_top_paying_roles_skills.png
├── csv_files/
│   ├── company_dim.csv
│   ├── job_postings_fact.csv
│   ├── skills_dim.csv
│   └── skills_job_dim.csv
├── sql_load/
│   ├── 1_create_database.sql
│   ├── 2_create_tables.sql
│   ├── 3_modify_tables.sql
├── project_sql/
│   ├── 1_top_paying_jobs.sql
│   ├── 2_top_paying_jobs_skills.sql
│   ├── 3_top_demanded_skills.sql
│   ├── 4_top_paying_skills.sql
│   └── 5_optimal_skills.sql
├── csv_files.rar
├── .gitignore
└── README.md
```

### 2. Get the files

Download or clone the project folder so that you have:

- the `csv_files` folder
- the SQL scripts
- this `README.md`

Make sure the CSV files stay in the same folder name used by the scripts:

- `company_dim.csv`
- `job_postings_fact.csv`
- `skills_dim.csv`
- `skills_job_dim.csv`

### 3. Create the database

Open `1_create_database.sql` in PostgreSQL or VS Code and run:

```sql
CREATE DATABASE sql_course;
```

If you already created the database, you can skip this step.

### 4. Create the tables

Run `2_create_tables.sql` to create the database tables:

- `company_dim`
- `skills_dim`
- `job_postings_fact`
- `skills_job_dim`

This script also adds primary keys, foreign keys, and indexes.

### 5. Load the CSV data into PostgreSQL

Open `3_modify_tables.sql`.

Before running it, update the file paths inside each `COPY` command so they match your local system.

Example:

```sql
COPY company_dim
FROM 'C:\Your\Path\To\sql\csv_files\company_dim.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');
```

Do the same for:

- `skills_dim.csv`
- `job_postings_fact.csv`
- `skills_job_dim.csv`

Then run the script to import the data.

### 6. Connect PostgreSQL in VS Code using SQLTools

If you are using the **SQLTools** extension in VS Code, do this:

1. Install **SQLTools**
2. Install the **PostgreSQL driver** for SQLTools
3. Open VS Code
4. Press **Ctrl + Shift + P**
5. Search for **SQLTools: Add New Connection**
6. Choose **PostgreSQL**
7. Enter your database details:
   - **Host:** `localhost`
   - **Port:** `5432`
   - **Database:** `sql_course`
   - **Username:** your PostgreSQL username
   - **Password:** your PostgreSQL password
8. Save the connection
9. Open any `.sql` file and run:
   - **SQLTools: Use Connection**
   - select your saved PostgreSQL connection

*Once connected, you can run the analysis SQL scripts directly in VS Code.*

---

# The Analysis
Each query for this project aimed at investigating specific aspects of the data analyst job market. Here’s how I approached each question:

### 1. Top Paying Data Analyst Jobs
To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote jobs. This query highlights the high paying opportunities in the field.

```sql
SELECT	
	job_id,
	job_title,
	job_location,
	job_schedule_type,
	salary_year_avg,
	job_posted_date,
    name AS company_name
FROM
    job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Data Analyst' AND 
    job_location = 'Anywhere' AND 
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10;
```
Here's the breakdown of the top data analyst jobs in 2023:
- **Wide Salary Range:** Top 10 paying data analyst roles span from $184,000 to $650,000, indicating significant salary potential in the field.
- **Diverse Employers:** Companies like SmartAsset, Meta, and AT&T are among those offering high salaries, showing a broad interest across different industries.
- **Job Title Variety:** There's a high diversity in job titles, from Data Analyst to Director of Analytics, reflecting varied roles and specializations within data analytics.

![Top Paying Roles](assets/1_top_paying_roles.png)
*Bar graph visualizing the salary for the top 10 salaries for data analysts; ChatGPT generated this graph from my SQL query results*

### 2. Skills for Top Paying Jobs
To understand what skills are required for the top-paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high-compensation roles.
```sql
WITH top_paying_jobs AS (
    SELECT	
        job_id,
        job_title,
        salary_year_avg,
        name AS company_name
    FROM
        job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_title_short = 'Data Analyst' AND 
        job_location = 'Anywhere' AND 
        salary_year_avg IS NOT NULL
    ORDER BY
        salary_year_avg DESC
    LIMIT 10
)

SELECT 
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC;
```
Here's the breakdown of the most demanded skills for the top 10 highest paying data analyst jobs in 2023:
- **SQL** is leading with a bold count of 8.
- **Python** follows closely with a bold count of 7.
- **Tableau** is also highly sought after, with a bold count of 6.
Other skills like **R**, **Snowflake**, **Pandas**, and **Excel** show varying degrees of demand.

![Top Paying Skills](assets/2_top_paying_roles_skills.png)
*Bar graph visualizing the count of skills for the top 10 paying jobs for data analysts; ChatGPT generated this graph from my SQL query results*

### 3. In-Demand Skills for Data Analysts

This query helped identify the skills most frequently requested in job postings, directing focus to areas with high demand.

```sql
SELECT 
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' 
    AND job_work_from_home = True 
GROUP BY
    skills
ORDER BY
    demand_count DESC
LIMIT 5;
```
Here's the breakdown of the most demanded skills for data analysts in 2023
- **SQL** and **Excel** remain fundamental, emphasizing the need for strong foundational skills in data processing and spreadsheet manipulation.
- **Programming** and **Visualization Tools** like **Python**, **Tableau**, and **Power BI** are essential, pointing towards the increasing importance of technical skills in data storytelling and decision support.

| Skills   | Demand Count |
|----------|--------------|
| SQL      | 7291         |
| Excel    | 4611         |
| Python   | 4330         |
| Tableau  | 3745         |
| Power BI | 2609         |

*Table of the demand for the top 5 skills in data analyst job postings*

### 4. Skills Based on Salary
Exploring the average salaries associated with different skills revealed which skills are the highest paying.
```sql
SELECT 
    skills,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = True 
GROUP BY
    skills
ORDER BY
    avg_salary DESC
LIMIT 25;
```
Here's a breakdown of the results for top paying skills for Data Analysts:
- **High Demand for Big Data & ML Skills:** Top salaries are commanded by analysts skilled in big data technologies (PySpark, Couchbase), machine learning tools (DataRobot, Jupyter), and Python libraries (Pandas, NumPy), reflecting the industry's high valuation of data processing and predictive modeling capabilities.
- **Software Development & Deployment Proficiency:** Knowledge in development and deployment tools (GitLab, Kubernetes, Airflow) indicates a lucrative crossover between data analysis and engineering, with a premium on skills that facilitate automation and efficient data pipeline management.
- **Cloud Computing Expertise:** Familiarity with cloud and data engineering tools (Elasticsearch, Databricks, GCP) underscores the growing importance of cloud-based analytics environments, suggesting that cloud proficiency significantly boosts earning potential in data analytics.

| Skills        | Average Salary ($) |
|---------------|-------------------:|
| pyspark       |            208,172 |
| bitbucket     |            189,155 |
| couchbase     |            160,515 |
| watson        |            160,515 |
| datarobot     |            155,486 |
| gitlab        |            154,500 |
| swift         |            153,750 |
| jupyter       |            152,777 |
| pandas        |            151,821 |
| elasticsearch |            145,000 |

*Table of the average salary for the top 10 paying skills for data analysts*

### 5. Most Optimal Skills to Learn

Combining insights from demand and salary data, this query aimed to pinpoint skills that are both in high demand and have high salaries, offering a strategic focus for skill development.

```sql
SELECT 
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count,
    ROUND(AVG(job_postings_fact.salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = True 
GROUP BY
    skills_dim.skill_id
HAVING
    COUNT(skills_job_dim.job_id) > 10
ORDER BY
    avg_salary DESC,
    demand_count DESC
LIMIT 25;
```

| Skill ID | Skills     | Demand Count | Average Salary ($) |
|----------|------------|--------------|-------------------:|
| 8        | go         | 27           |            115,320 |
| 234      | confluence | 11           |            114,210 |
| 97       | hadoop     | 22           |            113,193 |
| 80       | snowflake  | 37           |            112,948 |
| 74       | azure      | 34           |            111,225 |
| 77       | bigquery   | 13           |            109,654 |
| 76       | aws        | 32           |            108,317 |
| 4        | java       | 17           |            106,906 |
| 194      | ssis       | 12           |            106,683 |
| 233      | jira       | 20           |            104,918 |

*Table of the most optimal skills for data analyst sorted by salary*

Here's a breakdown of the most optimal skills for Data Analysts in 2023: 
- **High-Demand Programming Languages:** Python and R stand out for their high demand, with demand counts of 236 and 148 respectively. Despite their high demand, their average salaries are around $101,397 for Python and $100,499 for R, indicating that proficiency in these languages is highly valued but also widely available.
- **Cloud Tools and Technologies:** Skills in specialized technologies such as Snowflake, Azure, AWS, and BigQuery show significant demand with relatively high average salaries, pointing towards the growing importance of cloud platforms and big data technologies in data analysis.
- **Business Intelligence and Visualization Tools:** Tableau and Looker, with demand counts of 230 and 49 respectively, and average salaries around $99,288 and $103,795, highlight the critical role of data visualization and business intelligence in deriving actionable insights from data.
- **Database Technologies:** The demand for skills in traditional and NoSQL databases (Oracle, SQL Server, NoSQL) with average salaries ranging from $97,786 to $104,534, reflects the enduring need for data storage, retrieval, and management expertise.

---

# What I Learned

Throughout this adventure, I've turbocharged my SQL toolkit with some serious firepower:

- **🧩 Complex Query Crafting:** Mastered the art of advanced SQL, merging tables like a pro and wielding WITH clauses for ninja-level temp table maneuvers.
- **📊 Data Aggregation:** Got cozy with GROUP BY and turned aggregate functions like COUNT() and AVG() into my data-summarizing sidekicks.
- **💡 Analytical Wizardry:** Leveled up my real-world puzzle-solving skills, turning questions into actionable, insightful SQL queries.

---

# Conclusions

## SQL Scripts

### 1. `1_top_paying_jobs.sql`
Finds the highest-paying data analyst roles.

### 2. `2_top_paying_jobs_skills.sql`
Shows the skills required for top-paying jobs.

### 3. `3_top_demanded_skills.sql`
Finds the most in-demand skills for data analysts.

### 4. `4_top_paying_skills.sql`
Shows which skills are associated with higher salaries.

### 5. `5_optimal_skills.sql`
Identifies the most optimal skills based on both demand and salary.

## Example Workflow

A typical workflow for this project is:

1. Create the database.
2. Create the tables.
3. Import the CSV data.
4. Connect PostgreSQL in VS Code.
5. Run the SQL analysis files.
6. Review results and insights.

## Key Insights
From the analysis, several general insights emerged:

1. **Top-Paying Data Analyst Jobs**: The highest-paying jobs for data analysts that allow remote work offer a wide range of salaries, the highest at $650,000!
2. **Skills for Top-Paying Jobs**: High-paying data analyst jobs require advanced proficiency in SQL, suggesting it’s a critical skill for earning a top salary.
3. **Most In-Demand Skills**: SQL is also the most demanded skill in the data analyst job market, thus making it essential for job seekers.
4. **Skills with Higher Salaries**: Specialized skills, such as SVN and Solidity, are associated with the highest average salaries, indicating a premium on niche expertise.
5. **Optimal Skills for Job Market Value**: SQL leads in demand and offers for a high average salary, positioning it as one of the most optimal skills for data analysts to learn to maximize their market value.

## Closing Thoughts

This project enhanced my SQL skills and provided valuable insights into the data analyst job market. The findings from the analysis serve as a guide to prioritizing skill development and job search efforts. Aspiring data analysts can better position themselves in a competitive job market by focusing on high-demand, high-salary skills. This exploration highlights the importance of continuous learning and adaptation to emerging trends in the field of data analytics.

---

# Contributing

Contributions are welcome.

If you want to contribute:

1. Fork the repository
2. Create a new branch
3. Make your changes
4. Test the SQL scripts
5. Open a pull request

## Contribution guidelines

- Keep SQL queries clean and readable.
- Follow the existing naming convention for files.
- Update the README if you change setup steps or project structure.
- Make sure CSV paths and table names remain consistent.

---

# Future Improvements

Possible improvements for this project:

- Add more visualizations
- Expand the dataset with newer job postings
- Add automated SQL result exports
- Include more advanced salary trend analysis

---

# Author

### Abhinav Singhal
- **📍 Location:** Dehradun, Uttarakhand, India
- **📧 Email:** [abhinavasinghal876@gmail.com](mailto:abhinavasinghal876@gmail.com)
- **💼 LinkedIn:** [Abhinav Singhal](https://www.linkedin.com/in/abhinav-singhal-069a16260)
- **🐙 GitHub:** [singhal-876](https://github.com/singhal-876)

### Tech Stack
- **SQL**
- **PostgreSQL**
- **Visual Studio Code**
- **SQLTools VS Code Extension**
- **Git & GitHub**
- **WinRAR / 7-Zip for dataset extraction**

### Other Projects
- [Mini Airbnb](https://github.com/singhal-876/Mini_Airbnb)
- [Simon Says Game](https://github.com/singhal-876/Simon_Says_Game)
- [Spotify Web Clone](https://github.com/singhal-876/Spotify_Web_Clone)

### Acknowledgments
- **PostgreSQL** — for the database engine used in this project
- **Visual Studio Code** — for the coding environment
- **SQLTools VS Code** Extension — for connecting PostgreSQL with VS Code
- **GitHub** — for hosting and version control
- **WinRAR / 7-Zip** — for extracting the compressed dataset archive
- **The public job market dataset** — used for the analysis

---

<div align="center">

## Made with ❤️ by Abhinav Singhal
#### Last Updated: June 22, 2026

</div>
