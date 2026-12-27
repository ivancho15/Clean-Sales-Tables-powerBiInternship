let
  Origen = Csv.Document(File.Contents("C:\Users\Ivan\Desktop\task-01-clean-sales\raw\practice-data.csv"), [Delimiter = ",", Columns = 7, QuoteStyle = QuoteStyle.None]),
  #"Encabezados promovidos" = Table.PromoteHeaders(Origen, [PromoteAllScalars = true]),
  #"Tipo de columna cambiado" = Table.TransformColumnTypes(#"Encabezados promovidos", {{"sale_id", type text}, {"date", type date}, {"region", type text}, {"product", type text}, {"units", Int64.Type}, {"price", Int64.Type}, {"cost", Int64.Type}}, "es"),
  #"Tipo de columna cambiado 1" = Table.TransformColumnTypes(#"Tipo de columna cambiado", {{"price", Currency.Type}, {"cost", Currency.Type}, {"sale_id", type text}, {"region", type text}, {"product", type text}})
in
  #"Tipo de columna cambiado 1"