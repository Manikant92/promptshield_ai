// Edit llm_provider record
query "llm_provider/{llm_provider_id}" verb=PATCH {
  api_group = "PromptShield AI Core"

  input {
    int llm_provider_id? filters=min:1
    dblink {
      table = "llm_provider"
    }
  }

  stack {
    util.get_raw_input {
      encoding = "json"
      exclude_middleware = false
    } as $raw_input
  
    db.patch llm_provider {
      field_name = "id"
      field_value = $input.llm_provider_id
      data = `$input|pick:($raw_input|keys)`|filter_null|filter_empty_text
    } as $llm_provider
  }

  response = $llm_provider
}