// Delete usage_log record.
query "usage_log/{usage_log_id}" verb=DELETE {
  api_group = "PromptShield AI Core"

  input {
    int usage_log_id? filters=min:1
  }

  stack {
    db.del usage_log {
      field_name = "id"
      field_value = $input.usage_log_id
    }
  }

  response = null
}