// Add policy record
query policy verb=POST {
  api_group = "PromptShield AI Core"

  input {
    dblink {
      table = "policy"
    }
  }

  stack {
    db.add policy {
      data = {created_at: "now"}
    } as $policy
  }

  response = $policy
}