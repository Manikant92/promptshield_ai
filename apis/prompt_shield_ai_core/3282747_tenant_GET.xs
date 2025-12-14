// Query all tenant records
query tenant verb=GET {
  api_group = "PromptShield AI Core"

  input {
  }

  stack {
    db.query tenant {
      return = {type: "list"}
    } as $tenant
  }

  response = $tenant
}