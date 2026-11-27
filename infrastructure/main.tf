
# Consulta o catalogo criado manualmente
data "databricks_catalog" "sandbox" {
  name = "sandbox"
}

# Cria o schema Bronze
resource "databricks_schema" "bronze" {
  catalog_name = data.databricks_catalog.sandbox.name
  name         = "bronze"
}

# Cria o Volume
resource "databricks_volume" "landing" {
  catalog_name = data.databricks_catalog.sandbox.name
  schema_name  = databricks_schema.bronze.name
  name         = "landing"
  volume_type  = "MANAGED"
}
