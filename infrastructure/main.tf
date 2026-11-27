
# Criacao do Catalog
resource "databricks_catalog" "sandbox" {
  name    = "dev_sandbox"
  comment = "Catalogo criado via Terraform"
}

# Criacao do Schema
resource "databricks_schema" "bronze" {
  catalog_name = databricks_catalog.financeiro.name
  name         = "bronze"
  comment      = "Camada Bronze"
}

# Criacao do Volume
resource "databricks_volume" "landing" {
  catalog_name = databricks_catalog.sandbox.name
  schema_name  = databricks_schema.bronze.name
  name         = "landing"
  volume_type  = "MANAGED"
  comment      = "Volume de ingestao de arquivos"
}
