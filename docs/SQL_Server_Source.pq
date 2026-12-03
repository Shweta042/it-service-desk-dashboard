// OPTIONAL reference only. The supplied model already supports SQL Server via Manage Parameters.
// For normal use, set DataSourceMode to SQL Server 2022, configure the server/database, then refresh.
// This standalone SQL-only query preserves the six required sorting fields.
let
    Source = Sql.Database(SQLServerInstance, SQLDatabaseName),
    Raw = Source{[Schema="dbo", Item="Tickets"]}[Data],
    Selected = Table.SelectColumns(Raw, {"Ticket ID", "Created At", "Closed At", "Month", "Month No", "Status", "Ticket Type", "Category", "Priority", "SLA Target Hours", "SLA Status", "Feedback Score", "Ever Reopened", "Display Status", "Ticket Source"}),
    Clean = Table.ReplaceValue(Selected, "", null, Replacer.ReplaceValue, {"Closed At", "Feedback Score"}),
    Typed = Table.TransformColumnTypes(Clean, {{"Ticket ID", type text}, {"Created At", type datetime}, {"Closed At", type datetime}, {"Month", type text}, {"Month No", Int64.Type}, {"Status", type text}, {"Ticket Type", type text}, {"Category", type text}, {"Priority", type text}, {"SLA Target Hours", Int64.Type}, {"SLA Status", type text}, {"Feedback Score", Int64.Type}, {"Ever Reopened", type text}, {"Display Status", type text}, {"Ticket Source", type text}}, "en-US"),
    SortIndex = (labels as list, value as nullable text) as number => let position = List.PositionOf(labels, value) in if position < 0 then 999 else position,
    Sorted1 = Table.AddColumn(Typed, "Status Sort", each SortIndex({"Closed", "Open", "New", "In Progress"}, [Display Status]), Int64.Type),
    Sorted2 = Table.AddColumn(Sorted1, "Priority Sort", each SortIndex({"Critical", "High", "Medium", "Low"}, [Priority]), Int64.Type),
    Sorted3 = Table.AddColumn(Sorted2, "Category Sort", each SortIndex({"Access / Identity", "Hardware", "Software", "Network", "Email / Collaboration", "Other IT"}, [Category]), Int64.Type),
    Sorted4 = Table.AddColumn(Sorted3, "Source Sort", each SortIndex({"Email", "Phone", "Chat", "Portal", "Walk-in"}, [Ticket Source]), Int64.Type),
    Sorted5 = Table.AddColumn(Sorted4, "Type Sort", each SortIndex({"Incident", "Service request"}, [Ticket Type]), Int64.Type),
    Sorted6 = Table.AddColumn(Sorted5, "SLA Sort", each SortIndex({"Not breached", "Breached"}, [SLA Status]), Int64.Type)
in
    Sorted6
