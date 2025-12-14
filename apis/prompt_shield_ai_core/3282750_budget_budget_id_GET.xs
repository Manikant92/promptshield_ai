// Get budget record
query "budget/{budget_id}" verb=GET {
  api_group = "PromptShield AI Core"

  input {
    int budget_id? filters=min:1
  }

  stack {
    db.get budget {
      field_name = "id"
      field_value = $input.budget_id
    } as $budget
  
    precondition ($budget != null) {
      error_type = "notfound"
      error = "Not Found."
    }
  }

  response = $budget
}