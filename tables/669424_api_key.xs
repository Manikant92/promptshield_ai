table api_key {
  auth = false

  schema {
    int id
    timestamp created_at?=now
    text key?
    int tenant_id? {
      table = "tenant"
    }
  
    text status?
    timestamp last_used_at?
  }

  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "created_at", op: "desc"}]}
  ]
}