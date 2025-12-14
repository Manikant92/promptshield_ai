// Query all budget records
query budget verb=GET {
  api_group = "PromptShield AI Core"

  input {
  }

  stack {
    db.query budget {
      return = {type: "list"}
    } as $budget
  }

  response = $budget
}