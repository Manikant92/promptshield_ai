// Delete policy record.
query "policy/{policy_id}" verb=DELETE {
  api_group = "PromptShield AI Core"

  input {
    int policy_id? filters=min:1
  }

  stack {
    db.del policy {
      field_name = "id"
      field_value = $input.policy_id
    }
  }

  response = null
}