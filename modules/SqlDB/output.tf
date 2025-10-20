output "sql_server_id" {
  value = azurerm_mssql_server.key-server.id
}
output "sql_db_id" {
  value = azurerm_mssql_database.key-db.id
}
