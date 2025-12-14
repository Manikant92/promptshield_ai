table llm_provider {
  auth = false

  schema {
    int id
    timestamp created_at?=now
    text provider?
    text model?
    decimal cost_per_1k_tokens?
  }

  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "created_at", op: "desc"}]}
  ]
}