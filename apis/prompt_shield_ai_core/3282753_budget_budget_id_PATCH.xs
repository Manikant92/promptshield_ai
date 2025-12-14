// Edit budget record
query "budget/{budget_id}" verb=PATCH {
  api_group = "PromptShield AI Core"

  input {
    int budget_id? filters=min:1
    dblink {
      table = "budget"
    }
  }

  stack {
    util.get_raw_input {
      encoding = "json"
      exclude_middleware = false
    } as $raw_input
  
    db.patch budget {
      field_name = "id"
      field_value = $input.budget_id
      data = `$input|pick:($raw_input|keys)`|filter_null|filter_empty_text
    } as $budget
  }

  response = $budget
}