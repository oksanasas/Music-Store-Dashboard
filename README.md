# Music Store Sales Dashboard

A two-page sales dashboard for a digital music store, built as a data analytics portfolio project.

**[View the live dashboard](https://datastudio.google.com/reporting/8ffda247-6e93-4115-a668-a92858fd976c?hl=en)**

![Overview page](images/overview.png)

![Geography page](images/geography.png)

## Goal

Find out how the store could increase sales.

## Questions

1. How does revenue change over time? Is the store growing?
2. Is the change driven by the number of orders or by the average order value?
3. Which genres and artists bring the most revenue?
4. What share of the catalog has never sold?
5. Which countries lead by revenue, orders, average order value and customers?
6. Which genres are popular in the top countries?
7. Do customers buy again, and how long ago was their last purchase?

## Data

- **Source:** DBeaver Sample Database (SQLite), a training dataset of a music store
- **Period:** 1 January 2009 to 22 December 2013
- **Main tables:** Invoice, InvoiceLine, Track, Album, Artist, Genre

## Tools

- **DBeaver and SQL:** data checks and data marts
- **Google Sheets:** data storage for the dashboard
- **Looker Studio (Data Studio):** calculated fields, parameters and visualization

## Process

1. Defined the business goal and the questions.
2. Checked the data for missing values, duplicates, anomalies and inconsistent category names. No issues were found.
3. Built data marts with SQL:

| Data mart | One row per | Used for |
|---|---|---|
| `RevenueByMonth` | month | revenue, orders, average order value over time |
| `Sales` | invoice line | genres, artists, countries, filters |
| `Customers` | customer | purchase recency |
| `Tracks` | track | share of unsold tracks |

4. Designed and built the dashboard.

## Dashboard

- **Overview:** key metrics, trends with a metric switcher, top 10 genres or artists, customer recency and key insights
- **Geography:** country comparison table, revenue map and genre mix in the top five countries

## Key insights

| Finding | What to test |
|---|---|
| Revenue is flat at about $450–480 a year. | Track bundles or album discounts to raise the average order value. |
| The top countries differ mainly in customer count, not in spend per customer. | Customer acquisition as a growth lever. |
| 43% of tracks have never sold. | Recommendations that surface unsold tracks before expanding the catalog. |
| Genre revenue largely mirrors catalog size. Rock makes up about 35% of revenue and 37% of the catalog. | Sales relative to catalog size before investing in a genre. |

## Design decisions

- **A table for country comparison.** It shows four metrics at once; the map only gives a geographic overview.
- **Customer counts next to revenue.** Some countries have a single customer, so their higher average order value is not a reliable signal.
- **No repeat-customer chart.** All 59 customers bought 6 or 7 times, so a chart would add nothing. Purchase recency is shown instead.
- **Unsold tracks labeled "all time".** This metric does not depend on the date range.

## Limitations

- This is training data with unusually uniform purchasing behavior, so the findings should not be read as real market behavior.
- There is no cost data, so the project analyzes revenue, not profit.
- There is no marketing or traffic data, so the recommendations are hypotheses that need testing.
- The last order is dated 22 December 2013. The year is assumed to be practically complete.
