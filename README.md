
Project Title: Relational-Database-Analytics-with-SQLite

A SQL-based business intelligence project analyzing transactional retail data using SQLite. Queries span customer lifetime value, product category revenue, compensation benchmarking, and geographic loyalty segmentation — producing actionable insights from a normalized relational database.

Technologies Used

SQLite 3.45.1 — relational database engine
sqlite3 CLI — query execution and result validation
VS Code + SQLTools — development environment
Markdown — documentation and insight reporting


How to Run

- Ensure sqlite3 is installed on your machine
- Open a terminal and navigate to the project folder
- Launch the database:

bash   sqlite3 bais_sqlite_lab.db

Run any query by pasting it directly into the terminal, or execute the full file:

bash   sqlite3 bais_sqlite_lab.db < challenge.sql

What I Learned

- How to trace revenue through multiple joined tables (customers → orders → order_items → products) using aggregate functions at the correct level of granularity
- The practical difference between WHERE (row-level filtering before aggregation) and HAVING (group-level filtering after aggregation)
- How to use a self-join to compute department-level averages and compare them at the individual row level — a pattern applicable to any peer-benchmarking problem
- How status filters (Delivered vs. all statuses) can materially change revenue figures without affecting category ranking — an important distinction between gross and realized revenue
- The value of validating query results against raw table counts to catch aggregation errors early


Insights
Task 1 — Top 5 Customers by Lifetime Spend

Jacob Foster leads all customers with $8,722.67 in total spend, nearly $500 ahead of second-place Ethan Gomez ($8,206.19).
The top-2 customers together account for a disproportionately large share of total revenue, suggesting the customer base is concentrated; losing either account would have an outsized impact.
All order statuses (Pending, Shipped, Delivered, Cancelled) were included because the task asks for lifetime spend, which represents the full commercial relationship. Excluding cancelled orders is a valid alternative if the goal is to measure realised revenue, but that analysis is better suited to Task 2.


Task 2 — Revenue by Product Category

Electronics dominates, contributing roughly 65% of all-orders revenue and 59% of delivered-only revenue — an undisputed top category regardless of status filter.
Furniture is a strong second at ~33% of total revenue, meaning the business is essentially a two-category operation; Grocery and Stationery together make up less than 2% of revenue.
The category ranking is stable whether Cancelled/Pending/Shipped orders are included or not, which suggests cancellations and in-transit orders are spread proportionally across categories rather than concentrated in one.
The drop from all-orders to delivered-only (~46% decline for Electronics) is larger in absolute dollars than for other categories, worth monitoring if Electronics has a higher return or cancellation rate.


Task 3 — Employees Earning Above Department Average

Five of twelve employees beat their department average, which is a reasonable distribution and suggests departments are not uniformly top-heavy.
Maya Bennett (IT, $112,000) earns the most in absolute terms and sits well above her department's $105,333 average — IT is both the highest-paying and the most internally dispersed department.
Alice Nguyen (Sales, $72,000) stands out most relative to her department average of $61,000 — an 18% premium — which may reflect a senior or specialist role within a generally lower-paid team.
Farah Garcia (Finance, $91,000 vs. $89,500 average) has the narrowest gap of the five, indicating a relatively compressed salary band in that department.


Task 4 — Loyalty Distribution by City

Tampa is the only city with Gold customers, and with four Gold customers, it accounts for 100% of the Gold tier — making it the most strategically important city for premium retention efforts.
Every other city in the dataset (Brandon, Clearwater, Lakeland, Orlando, Sarasota, St. Petersburg) has exactly one customer, and none are Gold.
The Silver tier is split between Brandon, Sarasota, and St. Petersburg (one each), while Bronze customers are in Clearwater, Lakeland, and Orlando.
The geographic concentration of Gold customers in Tampa could reflect a local marketing success, proximity to a physical store, or demographic factors — worth investigating before expanding loyalty campaigns to other Florida cities.
With only 10 customers total, these patterns should be interpreted cautiously; a larger dataset would be needed to draw statistically meaningful geographic conclusions.
