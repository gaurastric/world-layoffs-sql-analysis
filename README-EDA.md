# World Layoffs: Exploratory Data Analysis (SQL)

An analysis of reported company layoffs, from around the start of COVID-19 to early 2023, using MySQL.

## Questions explored
- What are the largest single layoff and the highest percentage laid off?
- Which companies laid off their whole workforce, and how much funding had they raised?
- Which companies, industries and countries had the most layoffs?
- How did layoffs change by year and month?
- Who were the top 5 companies in each year?

## Key findings
- The largest single layoff was about **12,000** employees.
- Some companies laid off **100%** of their staff.
- **Amazon** had the highest total layoffs of any company.
- **Consumer** and **Retail** were among the hardest-hit industries.
- The **United States** had the most layoffs of any country.
- **2022** had the highest yearly total. 2023 was already high with only about three months of data.
- **2021** had far fewer reported layoffs than the other years. This is consistent with the post-COVID hiring and funding boom.

## SQL techniques used
- Aggregations: `SUM`, `MAX`, `MIN`, `GROUP BY`
- Date functions: `YEAR`, `SUBSTRING`
- Common table expressions (CTEs)
- Window functions: rolling total with `SUM() OVER`, yearly ranking with `DENSE_RANK()`

## Note on the data
Totals count only reported figures. Records with no `total_laid_off` value add nothing to the sums, so actual layoffs may be higher. The analysis focuses on headcount, because percentages can't be compared without company size.
