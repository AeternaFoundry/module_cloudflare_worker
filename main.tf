resource "cloudflare_worker" "workers" {
  for_each = var.workers

  account_id           = each.value.account_id
  name                 = each.value.name
  force                = each.value.force
  logpush              = each.value.logpush
  observability        = each.value.observability
  previews_base_config = each.value.previews_base_config
  subdomain            = each.value.subdomain
  tags                 = each.value.tags
  tail_consumers       = each.value.tail_consumers
}

