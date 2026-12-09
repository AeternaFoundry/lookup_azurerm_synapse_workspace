variable "synapse_workspace_lookup" {
  description = <<EOT
Map of synapse_workspace_lookup, attributes below
Required:
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name                = string
    resource_group_name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.synapse_workspace_lookup : (
        (can(regex("^[a-z0-9]([a-z0-9-]{0,48}[a-z0-9])?$", v.name))) && (!can(regex("-ondemand", v.name)))
      )
    ])
    error_message = "all of: must start and end with a letter or number, can contain only lowercase letters, numbers or hyphens, and be between 1 and 50 characters long; must not contain the string '-ondemand'"
  }
  validation {
    condition = alltrue([
      for k, v in var.synapse_workspace_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.synapse_workspace_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.synapse_workspace_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.synapse_workspace_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

