// Edit api_key record
query "api_key/{api_key_id}" verb=PATCH {
  api_group = "PromptShield AI Core"

  input {
    int api_key_id? filters=min:1
    dblink {
      table = "api_key"
    }
  }

  stack {
    util.get_raw_input {
      encoding = "json"
      exclude_middleware = false
    } as $raw_input
  
    db.patch api_key {
      field_name = "id"
      field_value = $input.api_key_id
      data = `$input|pick:($raw_input|keys)`|filter_null|filter_empty_text
    } as $api_key
  }

  response = $api_key
}