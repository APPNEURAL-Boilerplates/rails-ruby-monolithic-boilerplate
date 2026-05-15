module Health
  class HealthController < ApplicationController
    def show
      render_success(
        {
          status: "healthy",
          environment: Rails.env,
          time: Time.current.iso8601
        }
      )
    end
  end
end
