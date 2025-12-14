// Add api_key record
query api_key verb=POST {
  api_group = "PromptShield AI Core"

  input {
    dblink {
      table = "api_key"
    }
  }

  stack {
    db.add api_key {
      data = {created_at: "now"}
    } as $api_key
  }

  response = $api_key
}