module Users
  class Repository
    def all
      User.order(created_at: :desc)
    end

    def find(id)
      User.find(id)
    rescue ActiveRecord::RecordNotFound
      raise Common::AppError.not_found("User not found.")
    end

    def create(attributes)
      User.create!(attributes)
    end

    def update(id, attributes)
      user = find(id)
      user.update!(attributes)
      user
    end

    def delete(id)
      user = find(id)
      user.destroy!
      true
    end
  end
end
