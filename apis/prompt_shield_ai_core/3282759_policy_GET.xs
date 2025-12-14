// Query all policy records
query policy verb=GET {
  api_group = "PromptShield AI Core"

  input {
  }

  stack {
    db.query policy {
      return = {type: "list"}
    } as $policy
  }

  response = $policy
}