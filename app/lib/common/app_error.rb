module Common
  class AppError < StandardError
    attr_reader :code, :status

    def initialize(message, code: "APP_ERROR", status: :bad_request)
      super(message)
      @code = code
      @status = status
    end

    def self.not_found(message = "Resource not found.")
      new(message, code: "NOT_FOUND", status: :not_found)
    end

    def self.validation_failed(message = "Validation failed.")
      new(message, code: "VALIDATION_FAILED", status: :unprocessable_entity)
    end

    def self.conflict(message = "Resource already exists.")
      new(message, code: "CONFLICT", status: :conflict)
    end
  end
end
