// Get llm_provider record
query "llm_provider/{llm_provider_id}" verb=GET {
  api_group = "PromptShield AI Core"

  input {
    int llm_provider_id? filters=min:1
  }

  stack {
    db.get llm_provider {
      field_name = "id"
      field_value = $input.llm_provider_id
    } as $llm_provider
  
    precondition ($llm_provider != null) {
      error_type = "notfound"
      error = "Not Found."
    }
  }

  response = $llm_provider
}