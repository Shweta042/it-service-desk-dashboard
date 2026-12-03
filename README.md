# IT Service Desk Analysis | Power BI Report

A one-page IT service desk analytics project covering **January–December 2025**. The report tracks ticket volume, workflow status, reopened tickets, SLA performance, issue categories, intake channels, priority and customer feedback.


## Why I built this project:

I built this project to practice converting ticket-level service desk data into a clear operational overview. The aim is to make it easy to answer practical questions: how many tickets are being handled, which issues and channels create demand, how work is progressing, where SLA breaches occur, and how customers rate the support experience.

I also wanted to demonstrate how structured data, SQL analysis and an interactive report fit together in a portfolio project that can be explained clearly.

## What the project demonstrates:

- Organizing a typed Excel and CSV dataset with consistent ticket-level fields.
- Validating record counts, identifiers, dates, workflow statuses and feedback using Python.
- Defining a SQL Server 2022 database and writing T-SQL for service desk analysis.
- Building Power BI model measures that preserve intersecting chart filters and handle empty selections.
- Presenting the results with native KPI cards, doughnut charts, bar and column charts, and January–December month buttons.
- Switching from the included sample data to SQL Server through Power Query parameters.
- Documenting metric definitions, sample insights and verification limits for reproducible review.

## Dashboard preview / layout reference:

![Original layout reference used for the native Power BI report](images/layout-reference.png)

The native report includes:

- Eight headline cards: Total, Closed, Open, New, In Progress, Reopened, Incidents and Average Feedback.
- Ticket Status, SLA Compliance and Ticket Type doughnut charts.
- Category and Source bar charts, plus Priority and Customer Feedback column charts.
- All year and January–December month names without counts beside them.
- Native chart filtering and a reset button, with no ticket-details table on the page.

## Project structure:

| Folder or file | Contents |
| --- | --- |
| [README.md](README.md) | Project overview, metrics, insights and setup instructions. |
| [OPEN_IN_POWER_BI.txt](OPEN_IN_POWER_BI.txt) | Short steps to open, refresh and save the report as `.pbix`. |
| [data/](data/) | Canonical `Tickets_2025.csv` source data. |
| [data/excel/](data/excel/) | `Tickets_2025.xlsx`, including the formatted ticket table and data dictionary. |
| [python/](python/) | `analyze_tickets.py` for repeatable dataset validation and KPI summaries. |
| [sql/](sql/) | SQL Server 2022 database, sample-data loading and analytical query scripts. |
| [images/](images/) | Original dashboard layout reference. |
| [power-bi/](power-bi/) | `IT_Service_Desk.pbix`, `IT_Service_Desk.Report/` and `IT_Service_Desk.SemanticModel/`. Keep these together. |
| [docs/](docs/) | DAX definitions, SQL connection instructions, optional Power Query source and configuration manifest. |

## Dataset overview:

| Attribute | Detail |
| --- | --- |
| Coverage | Tickets created from 1 January through 31 December 2025. |
| Records | 1,930 unique tickets; one row per ticket. |
| Source fields | 15 CSV/Excel columns. |
| Workflow status | Closed, Open, New and In Progress, from `Display Status`. |
| Ticket type | Incident or Service request. |
| Categories | Access / Identity, Hardware, Software, Network, Email / Collaboration and Other IT. |
| Priority | Critical, High, Medium and Low. |
| Source channel | Email, Phone, Chat, Portal and Walk-in. |
| SLA | Priority-based target hours and a supplied breach classification. |
| Feedback | Scores from 1 to 5; blank means no response. |
| Reopening | A Yes/No ever-reopened flag, independent of current workflow status. |

### Metric definitions:

- **Synthetic data:** All records are portfolio samples. Source channels, detailed workflow states and reopen flags are synthetic attributes, not observed company events.
- **Month selection:** The report filters by ticket **creation month**, not closure month.
- **Status:** `Display Status` drives the four workflow states. The original binary `Status` remains in the source for traceability but is hidden in the report model.
- **Open versus non-closed:** Open is a specific workflow state. The combined non-closed population is Open + New + In Progress.
- **Reopened tickets:** Counts unique tickets with `Ever Reopened = Yes`; these may currently be closed or non-closed. Do not add this number to workflow status totals.
- **SLA:** The sample compares elapsed calendar hours with priority targets: Critical 4, High 8, Medium 24 and Low 48 hours. Non-closed tickets use the year-end snapshot at 1 January 2026. The report uses the supplied `SLA Status` field.
- **Average feedback:** Includes rated tickets only; missing ratings are excluded. No ratings displays an em dash.

The native model adds six hidden sort columns and a separate month-selection table. These are report helpers, not additional source records.

## Headline KPIs:

Full-year results calculated from the included dataset:

| KPI | Value |
| --- | ---: |
| Total tickets | 1,930 |
| Closed tickets | 1,815 |
| Open tickets | 51 |
| New tickets | 43 |
| In progress | 21 |
| Reopened tickets | 154 |
| Incidents raised | 1,087 |
| Average customer feedback | 3.92 / 5 |

The status counts reconcile: **1,815 + 51 + 43 + 21 = 1,930**. Service requests total **843** and appear in the Ticket Type chart. Feedback is based on **1,379 responses**.

## Top insights:

These observations describe the synthetic sample. They are not claims about a real support organization or evidence that a particular intervention improved performance.

1. **Most tickets are closed:** 1,815 tickets, or **94.0%**, are closed at the snapshot. The remaining 115 comprise 51 Open, 43 New and 21 In Progress tickets.
2. **SLA breaches warrant investigation:** 369 tickets (**19.1%**) are marked breached; 1,561 (**80.9%**) are not breached. A follow-up analysis could compare breaches across priority and category.
3. **Access / Identity is the largest category:** 520 tickets (**26.9%**) relate to access or identity issues. This is a useful candidate for exploring repeat requests and self-service opportunities.
4. **Incidents exceed service requests:** Incidents represent 1,087 tickets (**56.3%**), compared with 843 service requests (**43.7%**).
5. **Medium priority dominates:** 915 tickets (**47.4%**) are Medium priority. Critical tickets account for 129 (**6.7%**).
6. **Chat has the largest synthetic intake volume:** Chat accounts for 415 tickets (**21.5%**), followed by Email with 399. This distribution demonstrates channel analysis; it does not establish actual customer channel preferences.
7. **Feedback is generally positive:** The mean is **3.92/5** across 1,379 responses. There are 1,013 scores of 4 or 5, or **73.5% of responses**.
8. **December has the highest sample volume:** December contains 196 created tickets and February 132, the lowest. One synthetic year does not establish a recurring seasonal pattern.
9. **Reopened tickets make up 8.0%:** The 154 ever-reopened tickets offer an example of a quality metric to examine alongside closure and feedback.

## Tools used:

| Tool | Role in this project |
| --- | --- |
| Microsoft Excel | Structured source workbook, data dictionary and table filters. |
| Python 3 | Reproducible data validation and descriptive KPI summaries. |
| Microsoft SQL Server 2022 / T-SQL | Target database, data-loading scripts and analytical queries. |
| SQL Server Management Studio | Intended tool for executing the supplied SQL scripts on a local instance. |
| Power BI Desktop | Target application for opening, refreshing, editing and saving the native report. |
| DAX | KPI calculations, filtered counts, feedback and dynamic labels. |
| Power Query M | Embedded sample loading, explicit types, ordering helpers and configurable SQL source. |
| GitHub | Intended repository for project documentation and version-controlled files. |

## Run the project

### Open the native Power BI report

1. Extract the ZIP into a normal folder. Preserve all subfolders.
2. Open [power-bi/IT_Service_Desk.pbip](power-bi/IT_Service_Desk.pbip) in a current Power BI Desktop installation for Windows.
3. Select **Home → Refresh** to load the embedded sample into the model. The package contains no prebuilt local data cache.
4. Choose **View → Page view → Fit to page**.
5. Use the month buttons and chart segments to explore the report. In Desktop editing mode, **Ctrl+click** activates the reset button.
6. Choose **File → Save As → Power BI file (.pbix)** when you want a single-file copy.

### Use SQL Server 2022

Run the scripts in `sql/` in numeric order to create and load the dedicated `ITServiceDesk2025` portfolio database. The loading script replaces the contents of its `dbo.Tickets` table.

Then use **Transform data → Edit parameters**:

| Parameter | Value to use |
| --- | --- |
| `DataSourceMode` | `SQL Server 2022` |
| `SQLServerInstance` | Your actual server/instance name from SSMS. |
| `SQLDatabaseName` | `ITServiceDesk2025`, or your database containing the same `dbo.Tickets` schema. |

Apply the changes and refresh. Enter authentication details in Power BI's connection dialog; credentials are not stored in this repository. See [SQL Server setup](docs/SQL_SERVER_SETUP.md) for the required fields and full instructions.

The included default is **Sample** mode. `localhost` is a server placeholder, not a verified connection to your computer. You can return to the bundled dataset by setting `DataSourceMode` back to `Sample` and refreshing.

### Validate the source data with Python

From the repository root, run:

```bash
python python/analyze_tickets.py
```

The script uses only the Python standard library. It prints the headline totals and category distributions and checks the expected sample-data structure.


## About me:

I am developing my data analytics portfolio through practical projects involving Excel, Python, SQL and Power BI. I am interested in operational analytics, business intelligence and making data easier to understand through clear reporting.

- **Name:** Shweta 
- **Professional focus:** Data Analyst/SQL Analyst/Power BI Analyst
- **LinkedIn:** https://www.linkedin.com/in/shweta-moily/
- **GitHub:** https://github.com/Shweta042/it-service-desk-dashboard
- **Contact:** moilyshweta98@gmail.com



