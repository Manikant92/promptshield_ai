// Get api_key record
query "api_key/{api_key_id}" verb=GET {
  api_group = "PromptShield AI Core"

  input {
    int api_key_id? filters=min:1
  }

  stack {
    db.get api_key {
      field_name = "id"
      field_value = $input.api_key_id
    } as $api_key
  
    precondition ($api_key != null) {
      error_type = "notfound"
      error = "Not Found."
    }
  }

  response = $api_key
}