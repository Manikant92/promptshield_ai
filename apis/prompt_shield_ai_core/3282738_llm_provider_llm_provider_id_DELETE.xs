// Delete llm_provider record.
query "llm_provider/{llm_provider_id}" verb=DELETE {
  api_group = "PromptShield AI Core"

  input {
    int llm_provider_id? filters=min:1
  }

  stack {
    db.del llm_provider {
      field_name = "id"
      field_value = $input.llm_provider_id
    }
  }

  response = null
}