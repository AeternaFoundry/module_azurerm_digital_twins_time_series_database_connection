variable "digital_twins_time_series_database_connections" {
  description = <<EOT
Map of digital_twins_time_series_database_connections, attributes below
Required:
    - digital_twins_id
    - eventhub_name
    - eventhub_namespace_endpoint_uri
    - eventhub_namespace_id
    - kusto_cluster_id
    - kusto_cluster_uri
    - kusto_database_name
    - name
Optional:
    - eventhub_consumer_group_name
    - kusto_table_name
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    digital_twins_id                = string
    eventhub_name                   = string
    eventhub_namespace_endpoint_uri = string
    eventhub_namespace_id           = string
    kusto_cluster_id                = string
    kusto_cluster_uri               = string
    kusto_database_name             = string
    name                            = string
    eventhub_consumer_group_name    = optional(string)
    kusto_table_name                = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_time_series_database_connections : (
        (length(v.name) >= 3 && length(v.name) <= 50) && (!can(regex("^[0-9]+$", v.name))) && (can(regex("^[A-Za-z0-9][A-Za-z0-9-]+[A-Za-z0-9]$", v.name)))
      )
    ])
    error_message = "all of: must be between 3 and 50 characters; should not contain only numbers; must begin with a letter or number, end with a letter or number and contain only letters, numbers, and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_time_series_database_connections : (
        can(regex("^(/[^/]+/[^/]+)+$", v.digital_twins_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_time_series_database_connections : (
        can(regex("^[a-zA-Z0-9]([-._a-zA-Z0-9]{0,254}[a-zA-Z0-9])?$", v.eventhub_name))
      )
    ])
    error_message = "The event hub name can contain only letters, numbers, periods (.), hyphens (-),and underscores (_), up to 256 characters, and it must begin and end with a letter or number."
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_time_series_database_connections : (
        can(regex("^(/[^/]+/[^/]+)+$", v.eventhub_namespace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_time_series_database_connections : (
        length(v.eventhub_namespace_endpoint_uri) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_time_series_database_connections : (
        can(regex("^(/[^/]+/[^/]+)+$", v.kusto_cluster_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_time_series_database_connections : (
        length(v.kusto_cluster_uri) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_time_series_database_connections : (
        (!can(regex("^[\\s]+$", v.kusto_database_name))) && (can(regex("^[a-zA-Z0-9\\s._-]+$", v.kusto_database_name))) && (length(v.kusto_database_name) >= 0 && length(v.kusto_database_name) <= 260)
      )
    ])
    error_message = "all of: must not consist of whitespaces only; may only contain alphanumeric characters, whitespaces, dashes, underscores and dots; must be between 0 and 260 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_time_series_database_connections : (
        v.eventhub_consumer_group_name == null || (can(regex("^[a-zA-Z0-9]([-._a-zA-Z0-9]{0,48}[a-zA-Z0-9])?$", v.eventhub_consumer_group_name)))
      )
    ])
    error_message = "The consumer group name can contain only letters, numbers, periods (.), hyphens (-),and underscores (_), up to 50 characters, and it must begin and end with a letter or number."
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_time_series_database_connections : (
        v.kusto_table_name == null || ((!can(regex("^[\\s]+$", v.kusto_table_name))) && (can(regex("^[a-zA-Z0-9_\\s.-]+$", v.kusto_table_name))) && (length(v.kusto_table_name) >= 0 && length(v.kusto_table_name) <= 1024))
      )
    ])
    error_message = "all of: must not consist of whitespaces only; may only contain letters, digits, underscores, spaces, dashes and dots; must be between 0 and 1024 characters"
  }
}

