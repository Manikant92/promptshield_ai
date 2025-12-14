// Updates a user's profile details.
query "user/update" verb=POST {
  api_group = "PromptShield AI"
  auth = "user"

  input {
    // The ID of the user to update.
    int user_id
  
    // The new name for the user.
    text name? filters=trim
  
    // The new role for the user.
    text role? filters=trim
  }

  stack {
    db.get user {
      field_name = "id"
      field_value = $input.user_id
    } as $existing_user
  
    conditional {
      if ($existing_user == null) {
        throw {
          name = "NotFound"
          value = "User not found"
        }
      }
    }
  
    db.edit user {
      field_name = "id"
      field_value = $input.user_id
      data = {
        name: $input.name|first_notnull:$existing_user.name
        role: $input.role|first_notnull:$existing_user.role
      }
    } as $updated_user
  }

  response = $updated_user
}