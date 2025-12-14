// Add llm_provider record
query llm_provider verb=POST {
  api_group = "PromptShield AI Core"

  input {
    dblink {
      table = "llm_provider"
    }
  }

  stack {
    db.add llm_provider {
      data = {created_at: "now"}
    } as $llm_provider
  }

  response = $llm_provider
}