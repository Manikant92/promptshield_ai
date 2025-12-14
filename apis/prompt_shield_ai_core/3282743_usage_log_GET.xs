// Query all usage_log records
query usage_log verb=GET {
  api_group = "PromptShield AI Core"

  input {
  }

  stack {
    db.query usage_log {
      return = {type: "list"}
    } as $usage_log
  }

  response = $usage_log
}