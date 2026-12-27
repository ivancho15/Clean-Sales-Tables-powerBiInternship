let
  Origen = stg_sales,
  #"Filas agrupadas" = Table.Group(Origen, {"sale_id"}, {{"dup_count", each Table.RowCount(_), Int64.Type}}),
  #"Filas filtradas" = Table.SelectRows(#"Filas agrupadas", each [dup_count] > 1)
in
  #"Filas filtradas"