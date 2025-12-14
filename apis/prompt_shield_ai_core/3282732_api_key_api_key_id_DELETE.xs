// Delete api_key record.
query "api_key/{api_key_id}" verb=DELETE {
  api_group = "PromptShield AI Core"

  input {
    int api_key_id? filters=min:1
  }

  stack {
    db.del api_key {
      field_name = "id"
      field_value = $input.api_key_id
    }
  }

  response = null
}