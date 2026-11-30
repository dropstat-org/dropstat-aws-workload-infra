variable "name" { type = string }
variable "database_name" {
  type    = string
  default = "dropstat"
}

variable "master_username" {
  type    = string
  default = "appuser"
}

variable "db_subnet_group_name" {
  type    = string
  default = null
}

variable "min_capacity" {
  type    = number
  default = 0.5
}

variable "max_capacity" {
  type    = number
  default = 2.0
}

variable "skip_final_snapshot" {
  type    = bool
  default = true
}

variable "deletion_protection" {
  type    = bool
  default = false
}

variable "copy_tags_to_snapshot" {
  type    = bool
  default = false
}

variable "monitoring_interval" {
  type    = number
  default = 0
}

variable "performance_insights_enabled" {
  type    = bool
  default = false
}

variable "backup_retention_period" {
  type    = number
  default = 7
}

variable "snapshot_identifier" {
  description = "ARN or identifier of a DB snapshot to restore from. When set, database_name and master_username are ignored (taken from the snapshot)."
  type        = string
  default     = null
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "engine_version" {
  description = "Aurora MySQL engine version. When null and snapshot_identifier is set, Aurora auto-selects. Use an explicit version (e.g. '8.0.mysql_aurora.3.08.0') when restoring from a non-Aurora MySQL snapshot to avoid version resolution issues."
  type        = string
  default     = null
}

variable "enable_vpn_access" {
  description = "Si es true, agrega una regla de ingress al SG de Aurora permitiendo acceso desde las subnets tgw-attachment de la cuenta network (Headscale/Tailscale subnet router). Requiere que el caller pase un provider aliased aws.network."
  type        = bool
  default     = false
}

variable "enable_http_endpoint" {
  description = "Enables the RDS Data API (HTTP endpoint) on the cluster."
  type        = bool
  default     = false
}
