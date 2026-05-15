module Common
  module APIResponse
    extend ActiveSupport::Concern

    private

    def render_success(data = {}, status: :ok, meta: nil)
      body = {
        ok: true,
        data: data,
        requestId: request.request_id
      }
      body[:meta] = meta if meta.present?

      render json: body, status: status
    end

    def error_response(code:, message:, status:)
      render json: {
        ok: false,
        error: {
          code: code,
          message: message
        },
        requestId: request.request_id
      }, status: status
    end
  end
end
