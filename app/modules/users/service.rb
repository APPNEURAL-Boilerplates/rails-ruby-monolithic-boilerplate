module Users
  class Service
    def initialize(repository: Repository.new)
      @repository = repository
    end

    def list
      repository.all
    end

    def get(id)
      repository.find(id)
    end

    def create(attributes)
      repository.create(clean(attributes))
    rescue ActiveRecord::RecordInvalid => error
      raise Common::AppError.validation_failed(error.record.errors.full_messages.to_sentence)
    rescue ActiveRecord::RecordNotUnique
      raise Common::AppError.conflict("Email already exists.")
    end

    def update(id, attributes)
      repository.update(id, clean(attributes).compact_blank)
    rescue ActiveRecord::RecordInvalid => error
      raise Common::AppError.validation_failed(error.record.errors.full_messages.to_sentence)
    rescue ActiveRecord::RecordNotUnique
      raise Common::AppError.conflict("Email already exists.")
    end

    def delete(id)
      repository.delete(id)
    end

    private

    attr_reader :repository

    def clean(attributes)
      attributes.to_h.symbolize_keys.slice(:name, :email)
    end
  end
end
