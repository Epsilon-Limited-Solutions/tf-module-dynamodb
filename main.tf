locals {
  common_tags = merge(
    var.tags,
    {
      Environment = var.environment
      ManagedBy   = "Terraform"
      Module      = "tf-module-dynamodb"
    }
  )
}

resource "aws_dynamodb_table" "this" {
  billing_mode = var.billing_mode
  hash_key     = var.hash_key
  name         = var.table_name
  range_key    = var.range_key
  stream_enabled   = var.enable_streams
  stream_view_type = var.enable_streams ? var.stream_view_type : null

  dynamic "attribute" {
    for_each = var.attributes

    content {
      name = attribute.value.name
      type = attribute.value.type
    }
  }

  dynamic "global_secondary_index" {
    for_each = var.global_secondary_indexes

    content {
      hash_key        = global_secondary_index.value.hash_key
      name            = global_secondary_index.value.name
      projection_type = global_secondary_index.value.projection_type
      range_key       = global_secondary_index.value.range_key
    }
  }

  server_side_encryption {
    enabled     = var.enable_encryption
    kms_key_arn = var.kms_key_arn
  }

  point_in_time_recovery {
    enabled = var.enable_point_in_time_recovery
  }

  ttl {
    attribute_name = var.ttl_attribute_name
    enabled        = var.ttl_enabled
  }

  tags = local.common_tags
}
