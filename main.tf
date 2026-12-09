resource "aws_networkflowmonitor_scope" "networkflowmonitor_scopes" {
  for_each = var.networkflowmonitor_scopes

  region = each.value.region
  tags   = each.value.tags

  dynamic "target" {
    for_each = each.value.target != null ? each.value.target : []
    content {
      region = target.value.region
      dynamic "target_identifier" {
        for_each = target.value.target_identifier != null ? target.value.target_identifier : []
        content {
          dynamic "target_id" {
            for_each = target_identifier.value.target_id != null ? target_identifier.value.target_id : []
            content {
              account_id = target_id.value.account_id
            }
          }
          target_type = target_identifier.value.target_type
        }
      }
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

