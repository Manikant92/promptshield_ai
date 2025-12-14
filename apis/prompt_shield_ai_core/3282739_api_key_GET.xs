// Query all api_key records
query api_key verb=GET {
  api_group = "PromptShield AI Core"

  input {
  }

  stack {
    db.query api_key {
      return = {type: "list"}
    } as $api_key
  }

  response = $api_key
}