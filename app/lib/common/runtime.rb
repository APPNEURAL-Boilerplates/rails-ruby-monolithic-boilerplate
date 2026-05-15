module Common
  module Runtime
    BOOTED_AT = Time.current

    def self.uptime_seconds
      (Time.current - BOOTED_AT).round(3)
    end
  end
end
