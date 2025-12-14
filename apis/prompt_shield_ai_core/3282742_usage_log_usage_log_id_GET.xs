// Get usage_log record
query "usage_log/{usage_log_id}" verb=GET {
  api_group = "PromptShield AI Core"

  input {
    int usage_log_id? filters=min:1
  }

  stack {
    db.get usage_log {
      field_name = "id"
      field_value = $input.usage_log_id
    } as $usage_log
  
    precondition ($usage_log != null) {
      error_type = "notfound"
      error = "Not Found."
    }
  }

  response = $usage_log
}