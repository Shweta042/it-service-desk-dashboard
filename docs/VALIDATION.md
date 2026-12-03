# Validation record

## Passed

- Microsoft `powerbi-report-author` v0.5.0 validation, including remote JSON schemas: **0 errors and 0 warnings**.
- One 1366 × 768 report page with 23 native visual containers; all visual bounds lie inside the page.
- Report-to-model paths, field and measure references, sort columns, resource files, bookmark references and interaction targets.
- All 1,930 source tickets preserved; embedded sample CSV matches the supplied source data.
- Python analysis reproduced annual headline totals: 1,930 total; 1,815 closed; 51 open; 43 new; 21 in progress; 154 ever reopened; 1,087 incidents; feedback 3.92/5 from 1,379 responses.
- Source Excel workbook copied without alteration.
- ZIP integrity and the final project folder structure checked after packaging.

## Remaining verification in Power BI Desktop

Power BI Desktop is a Windows application and was unavailable in the generation environment. Native rendering, DAX execution, the initial refresh and a live SQL Server connection were not executed. Structural validation does not certify pixel-exact rendering or every runtime interaction.

Open `power-bi/IT_Service_Desk.pbip` in current Power BI Desktop for Windows, select **Home → Refresh**, then check month selection, chart filtering and **Reset all filters**. In editing view, Ctrl+click the reset button. Choose **View → Page view → Fit to page** and **File → Save As → Power BI file (*.pbix)**.

The supplied screenshot is the original HTML layout reference, not a rendered image from Power BI Desktop. No completed `.pbix` binary is included.
