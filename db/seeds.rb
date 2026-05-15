Users::User.find_or_create_by!(email: "ada@example.com") do |user|
  user.name = "Ada Lovelace"
end
