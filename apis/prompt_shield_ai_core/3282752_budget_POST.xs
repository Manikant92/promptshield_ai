// Add budget record
query budget verb=POST {
  api_group = "PromptShield AI Core"

  input {
    dblink {
      table = "budget"
    }
  }

  stack {
    db.add budget {
      data = {created_at: "now"}
    } as $budget
  }

  response = $budget
}