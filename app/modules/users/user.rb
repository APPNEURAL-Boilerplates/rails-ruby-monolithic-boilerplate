require "uri"

module Users
  class User < ApplicationRecord
    self.table_name = "users"

    normalizes :email, with: ->(email) { email.to_s.strip.downcase }

    validates :name, presence: true, length: { minimum: 2, maximum: 120 }
    validates :email,
              presence: true,
              uniqueness: { case_sensitive: false },
              format: { with: URI::MailTo::EMAIL_REGEXP }
  end
end
