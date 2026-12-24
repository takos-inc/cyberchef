variable "project_name" {
  description = "Unique resource-name prefix for this CyberChef installation in the target Edge Space."
  type        = string
  default     = "cyberchef"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,50}[a-z0-9]$", var.project_name))
    error_message = "project_name must be 3-52 lowercase letters, numbers, or hyphens, starting with a letter and ending with a letter or number."
  }
}

variable "assets_manifest_url" {
  description = "Public HTTPS URL of the immutable Worker/2.0.0 static assets JSON manifest (direct HTTP 200, zero redirects, identity encoding)."
  type        = string
  default     = "https://raw.githubusercontent.com/takos-inc/cyberchef/2ce9061f04b44dd4d3ba90d376a984635c2c8789/deploy/takoform-edge-v1/artifacts/assets-manifest.json"
  nullable    = false

  validation {
    condition = (
      length(var.assets_manifest_url) <= 8192 &&
      can(regex("^https://[A-Za-z0-9][A-Za-z0-9.-]*\\.[A-Za-z0-9-]+(/[^?#[:space:]]*)?$", var.assets_manifest_url)) &&
      !can(regex("^https://[0-9]+(\\.[0-9]+){3}(/|$)", var.assets_manifest_url)) &&
      !can(regex("^https://[^/:?#]+\\.(localhost|local|internal|lan|home\\.arpa|test|invalid|example)(/|$)", lower(var.assets_manifest_url)))
    )
    error_message = "assets_manifest_url must be a public-DNS https URL with no port, credentials, query, or fragment."
  }
}

variable "assets_manifest_sha256" {
  description = "Lowercase 64-hex SHA-256 digest of the Worker/2.0.0 static assets JSON manifest bytes."
  type        = string
  default     = "e07538182349a8c6992b92475363b270c77f8b85578a1d20aec2fdcb4cf4446d"
  nullable    = false

  validation {
    condition     = can(regex("^[0-9a-f]{64}$", var.assets_manifest_sha256))
    error_message = "assets_manifest_sha256 must be a 64-character lowercase hexadecimal SHA-256 digest."
  }
}
