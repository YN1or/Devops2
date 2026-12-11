output "app_config_path" {
  description = "Path to the generated config file"
  value       = local_file.app_config.filename
}
