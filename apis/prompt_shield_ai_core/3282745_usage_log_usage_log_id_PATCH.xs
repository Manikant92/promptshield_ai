// Edit usage_log record
query "usage_log/{usage_log_id}" verb=PATCH {
  api_group = "PromptShield AI Core"

  input {
    int usage_log_id? filters=min:1
    dblink {
      table = "usage_log"
    }
  }

  stack {
    util.get_raw_input {
      encoding = "json"
      exclude_middleware = false
    } as $raw_input
  
    db.patch usage_log {
      field_name = "id"
      field_value = $input.usage_log_id
      data = `$input|pick:($raw_input|keys)`|filter_null|filter_empty_text
    } as $usage_log
  }

  response = $usage_log
}