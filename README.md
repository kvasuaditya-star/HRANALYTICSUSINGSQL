# HR Analytics Using SQL

This repository contains a comprehensive HR Analytics project using SQL. It is designed to analyze employee data to understand attrition trends, salary distribution, and workforce performance, following best practices for a structured and decision-focused data analysis project.

## Project Structure

The project consists of two main SQL scripts:

1. **`01_schema_and_mock_data.sql`**: This script creates the foundational relational database schema, consisting of `employees`, `departments`, `salaries`, `performance_reviews`, and `attrition` tables. It also inserts mock data to allow for robust querying and testing.
2. **`02_hr_analytics_queries.sql`**: This script contains the analytical SQL queries designed to extract actionable HR insights from the data.

## Key Insights Addressed

The queries in this project address the following core HR questions:

*   **Attrition Rate**: What is the overall percentage of employees leaving the company?
*   **Department-wise Attrition**: Which specific departments are experiencing the highest turnover?
*   **Salary Averages**: How are salaries distributed across different departments, and are there notable gaps?
*   **Top Performers**: Who are the employees with the highest performance scores?
*   **Performance vs. Salary**: Is there a correlation between high performance reviews and compensation?

## How to Run

1.  Execute `01_schema_and_mock_data.sql` in your SQL environment (e.g., PostgreSQL, MySQL, SQL Server) to set up the database and data.
2.  Run the queries in `02_hr_analytics_queries.sql` to generate the analytics reports.

## Principles Followed
*   **Well-Structured**: Tables are properly linked using relational keys (Primary/Foreign Keys).
*   **Accurate and Reliable**: Standard aggregation functions (`COUNT`, `AVG`, `MIN`, `MAX`) and joins are used.
*   **Decision-Focused**: The queries provide direct answers to high-value HR questions.
*   **Reproducible**: The entire pipeline from schema creation to data analysis is saved as reproducible SQL scripts.
