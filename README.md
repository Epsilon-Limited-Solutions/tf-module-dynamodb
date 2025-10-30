# tf-module-dynamodb

DynamoDB table with encryption, streams, and PITR.

## Usage

```hcl
module "users_table" {
  source = "./tf-module-dynamodb"

  table_name   = "users"
  environment  = "production"
  billing_mode = "PAY_PER_REQUEST"
  
  hash_key  = "user_id"
  range_key = "created_at"
  
  attributes = [
    { name = "user_id", type = "S" },
    { name = "created_at", type = "N" },
    { name = "email", type = "S" }
  ]
  
  global_secondary_indexes = [
    {
      name            = "email-index"
      hash_key        = "email"
      projection_type = "ALL"
    }
  ]
  
  enable_encryption             = true
  enable_point_in_time_recovery = true
  enable_streams                = true
}
```
