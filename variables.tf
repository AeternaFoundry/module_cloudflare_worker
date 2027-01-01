variable "workers" {
  description = <<EOT
Map of workers, attributes below
Required:
    - account_id
    - name
Optional:
    - force
    - logpush
    - observability
    - previews_base_config
    - subdomain
    - tags
    - tail_consumers
EOT

  type = map(object({
    account_id = string
    name       = string
    force      = optional(bool)
    logpush    = optional(bool)
    observability = optional(object({
      enabled            = optional(bool)
      head_sampling_rate = optional(number)
      issues = optional(object({
        enabled = optional(bool)
      }))
      logs = optional(object({
        destinations       = optional(list(string))
        enabled            = optional(bool)
        head_sampling_rate = optional(number)
        invocation_logs    = optional(bool)
        persist            = optional(bool)
      }))
      traces = optional(object({
        destinations       = optional(list(string))
        enabled            = optional(bool)
        head_sampling_rate = optional(number)
        persist            = optional(bool)
        propagation_policy = optional(string)
      }))
    }))
    previews_base_config = optional(object({
      cache_options = optional(object({
        cross_version_cache = optional(bool)
        enabled             = optional(bool)
      }))
      env = optional(map(object({
        type = string
      })))
      limits = optional(object({
        cpu_ms      = optional(number)
        subrequests = optional(number)
      }))
      logpush = optional(bool)
      observability = optional(object({
        enabled            = optional(bool)
        head_sampling_rate = optional(number)
        issues = optional(object({
          enabled = optional(bool)
        }))
        logs = optional(object({
          destinations       = optional(list(string))
          enabled            = optional(bool)
          head_sampling_rate = optional(number)
          invocation_logs    = optional(bool)
          persist            = optional(bool)
        }))
        redact_query_string = optional(bool)
        traces = optional(object({
          destinations       = optional(list(string))
          enabled            = optional(bool)
          head_sampling_rate = optional(number)
          persist            = optional(bool)
          propagation_policy = optional(string)
        }))
      }))
      placement = optional(object({
        host     = optional(string)
        hostname = optional(string)
        mode     = optional(string)
        region   = optional(string)
        target = optional(list(object({
          host     = optional(string)
          hostname = optional(string)
          region   = optional(string)
        })))
      }))
      tail_consumers = optional(set(object({
        name = string
      })))
    }))
    subdomain = optional(object({
      enabled          = optional(bool)
      previews_enabled = optional(bool)
    }))
    tags = optional(set(string))
    tail_consumers = optional(set(object({
      name = string
    })))
  }))
}

