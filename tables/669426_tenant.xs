table tenant {
  auth = false

  schema {
    int id
    timestamp created_at?=now
    text name?
    text plan?
  }

  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "created_at", op: "desc"}]}
  ]
}