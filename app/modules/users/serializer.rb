module Users
  class Serializer
    def self.render(user)
      {
        id: user.id,
        name: user.name,
        email: user.email,
        createdAt: user.created_at&.iso8601,
        updatedAt: user.updated_at&.iso8601
      }
    end

    def self.render_collection(users)
      users.map { |user| render(user) }
    end
  end
end
