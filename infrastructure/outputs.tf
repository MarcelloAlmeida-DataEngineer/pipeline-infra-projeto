
output "catalog_name" {
  value = data.databricks_catalog.sandbox.name
}

output "schema_name" {
  value = databricks_schema.bronze.name
}

output "volume_path" {
  value = "/Volumes/${data.databricks_catalog.sandbox.name}/${databricks_schema.bronze.name}/${databricks_volume.landing.name}"
}
