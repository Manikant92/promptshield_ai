// Get tenant record
query "tenant/{tenant_id}" verb=GET {
  api_group = "PromptShield AI Core"

  input {
    int tenant_id? filters=min:1
  }

  stack {
    db.get tenant {
      field_name = "id"
      field_value = $input.tenant_id
    } as $tenant
  
    precondition ($tenant != null) {
      error_type = "notfound"
      error = "Not Found."
    }
  }

  response = $tenant
}