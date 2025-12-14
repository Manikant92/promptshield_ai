table usage_log {
  auth = false

  schema {
    int id
    timestamp created_at?=now
    int tenant_id? {
      table = "tenant"
    }
  
    int user_id? {
      table = "user"
    }
  
    text feature?
    text provider?
    text model?
    int tokens_in?
    int tokens_out?
    decimal cost?
    timestamp timestamp?
  }

  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "created_at", op: "desc"}]}
  ]
}