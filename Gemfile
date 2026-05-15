source "https://rubygems.org"

ruby "3.3.11"

gem "rails", "~> 8.1.3"
gem "sqlite3", ">= 2.1"
gem "puma", ">= 6.0"
gem "rack-cors", ">= 2.0"
gem "bootsnap", ">= 1.18", require: false
gem "tzinfo-data", platforms: %i[windows jruby]

group :development, :test do
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
  gem "dotenv-rails", ">= 3.1"
end

group :development do
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
end
