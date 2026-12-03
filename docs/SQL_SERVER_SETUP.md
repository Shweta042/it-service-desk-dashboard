# Connect the report to SQL Server 2022

The Power BI report includes three parameters. You can switch its data source without editing M code.

## Parameters

| Parameter | Included value | Purpose |
| --- | --- | --- |
| `DataSourceMode` | `Sample` | Choose `Sample` or `SQL Server 2022`. |
| `SQLServerInstance` | `localhost` | Replace with the server/instance name you use in SQL Server Management Studio. |
| `SQLDatabaseName` | `ITServiceDesk2025` | Database containing the `dbo.Tickets` table. |

`localhost` is a placeholder, not a verified connection to your computer. The default Sample mode uses the bundled synthetic data and does not connect to SQL Server.

## Use your SQL Server instance

1. Run the supplied database creation and sample-data loading scripts in SQL Server Management Studio if you have not already created `ITServiceDesk2025.dbo.Tickets`. The data-loading script replaces the contents of that dedicated portfolio table.
2. Open `power-bi/IT_Service_Desk.pbip` in Power BI Desktop.
3. Choose **Home → Transform data → Edit parameters**. Alternatively, open Power Query Editor, then **Home → Manage parameters**.
4. Set `DataSourceMode` to **SQL Server 2022**, enter your actual `SQLServerInstance`, and set `SQLDatabaseName` to the correct database.
5. Apply the parameter changes and select **Home → Refresh**. If the Power Query Editor is open, use **Close & Apply**.
6. When Power BI asks for access, choose the authentication method that your SQL Server uses. Credentials belong in Power BI's connection dialog; the project contains no usernames or passwords.
7. Confirm that the cards and charts populate. Save the report as `.pbix` if you want a single Power BI file.

If you use the supplied 1,930-row dataset, the annual totals should be 1,930 tickets, 1,815 closed, 51 open, 43 new, 21 in progress and 154 ever reopened. Your own data will produce its own totals.

## Required table schema

The query expects these 15 source field names in `dbo.Tickets`:

`Ticket ID`, `Created At`, `Closed At`, `Month`, `Month No`, `Status`, `Ticket Type`, `Category`, `Priority`, `SLA Target Hours`, `SLA Status`, `Feedback Score`, `Ever Reopened`, `Display Status`, `Ticket Source`.

The query then applies the same type conversions, blank handling and six hidden sort columns used by Sample mode. Keep the data limited to 2025 for this report; its month selector and date labels are designed for one calendar year.

## Return to the bundled sample

Set `DataSourceMode` back to **Sample**, apply, and refresh. The server and database parameter values are ignored in Sample mode.

## Verification scope

The source switch, parameter definitions and field mappings have been checked structurally. A live SQL Server connection and Power BI Desktop refresh have not been executed in this environment. Test against your own instance before publishing.

Microsoft references:
- https://learn.microsoft.com/en-us/power-query/power-query-query-parameters
- https://learn.microsoft.com/en-us/power-query/connectors/sql-server
