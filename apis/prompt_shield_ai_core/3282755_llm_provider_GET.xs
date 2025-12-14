// Query all llm_provider records
query llm_provider verb=GET {
  api_group = "PromptShield AI Core"

  input {
  }

  stack {
    db.query llm_provider {
      return = {type: "list"}
    } as $llm_provider
  }

  response = $llm_provider
}