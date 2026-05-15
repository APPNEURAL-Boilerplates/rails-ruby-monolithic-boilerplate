module Root
  class RootController < ApplicationController
    def index
      render_success(
        {
          name: "rails-ruby-monolithic-boilerplate",
          framework: "Ruby on Rails",
          architecture: "modular-monolith",
          environment: Rails.env,
          uptimeSeconds: Common::Runtime.uptime_seconds,
          links: {
            health: "/health",
            users: "/api/v1/users"
          }
        }
      )
    end
  end
end
