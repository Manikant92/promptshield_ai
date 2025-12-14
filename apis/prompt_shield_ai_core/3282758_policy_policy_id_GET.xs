// Get policy record
query "policy/{policy_id}" verb=GET {
  api_group = "PromptShield AI Core"

  input {
    int policy_id? filters=min:1
  }

  stack {
    db.get policy {
      field_name = "id"
      field_value = $input.policy_id
    } as $policy
  
    precondition ($policy != null) {
      error_type = "notfound"
      error = "Not Found."
    }
  }

  response = $policy
}