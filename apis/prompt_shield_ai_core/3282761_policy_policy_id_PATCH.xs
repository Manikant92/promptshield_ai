// Edit policy record
query "policy/{policy_id}" verb=PATCH {
  api_group = "PromptShield AI Core"

  input {
    int policy_id? filters=min:1
    dblink {
      table = "policy"
    }
  }

  stack {
    util.get_raw_input {
      encoding = "json"
      exclude_middleware = false
    } as $raw_input
  
    db.patch policy {
      field_name = "id"
      field_value = $input.policy_id
      data = `$input|pick:($raw_input|keys)`|filter_null|filter_empty_text
    } as $policy
  }

  response = $policy
}