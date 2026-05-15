class ApplicationController < ActionController::API
  include Common::APIResponse

  before_action :set_default_response_format
  after_action :set_security_headers

  rescue_from StandardError, with: :render_unexpected_error
  rescue_from Common::AppError, with: :render_app_error
  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found
  rescue_from ActiveRecord::RecordInvalid, with: :render_record_invalid
  rescue_from ActiveRecord::RecordNotUnique, with: :render_record_not_unique
  rescue_from ActionController::ParameterMissing, with: :render_bad_request
  rescue_from ActionController::UnpermittedParameters, with: :render_bad_request
  rescue_from ActionDispatch::Http::Parameters::ParseError, with: :render_invalid_json

  def route_not_found
    error_response(
      code: "NOT_FOUND",
      message: "The requested endpoint was not found.",
      status: :not_found
    )
  end

  def method_not_allowed
    error_response(
      code: "METHOD_NOT_ALLOWED",
      message: "HTTP method not allowed for this endpoint.",
      status: :method_not_allowed
    )
  end

  private

  def set_default_response_format
    request.format = :json
  end

  def set_security_headers
    response.set_header("X-Content-Type-Options", "nosniff")
    response.set_header("X-Frame-Options", "DENY")
    response.set_header("Referrer-Policy", "no-referrer")
    response.set_header("X-Request-Id", request.request_id)
  end

  def render_app_error(error)
    error_response(code: error.code, message: error.message, status: error.status)
  end

  def render_not_found(error)
    error_response(code: "NOT_FOUND", message: error.message, status: :not_found)
  end

  def render_record_invalid(error)
    error_response(
      code: "VALIDATION_FAILED",
      message: error.record.errors.full_messages.to_sentence,
      status: :unprocessable_entity
    )
  end

  def render_record_not_unique(_error)
    error_response(code: "CONFLICT", message: "Resource already exists.", status: :conflict)
  end

  def render_bad_request(error)
    error_response(code: "BAD_REQUEST", message: error.message, status: :bad_request)
  end

  def render_invalid_json(_error)
    error_response(code: "INVALID_JSON", message: "Request body must be valid JSON.", status: :bad_request)
  end

  def render_unexpected_error(error)
    Rails.logger.error(error.full_message)
    error_response(
      code: "INTERNAL_ERROR",
      message: "An unexpected error occurred.",
      status: :internal_server_error
    )
  end
end
