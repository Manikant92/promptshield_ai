// Add usage_log record
query usage_log verb=POST {
  api_group = "PromptShield AI Core"

  input {
    dblink {
      table = "usage_log"
    }
  }

  stack {
    db.add usage_log {
      data = {created_at: "now"}
    } as $usage_log
  }

  response = $usage_log
}