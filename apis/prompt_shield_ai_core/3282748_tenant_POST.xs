// Add tenant record
query tenant verb=POST {
  api_group = "PromptShield AI Core"

  input {
    dblink {
      table = "tenant"
    }
  }

  stack {
    db.add tenant {
      data = {created_at: "now"}
    } as $tenant
  }

  response = $tenant
}