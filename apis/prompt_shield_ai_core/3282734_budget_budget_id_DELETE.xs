// Delete budget record.
query "budget/{budget_id}" verb=DELETE {
  api_group = "PromptShield AI Core"

  input {
    int budget_id? filters=min:1
  }

  stack {
    db.del budget {
      field_name = "id"
      field_value = $input.budget_id
    }
  }

  response = null
}