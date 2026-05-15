ENV["BUNDLE_GEMFILE"] ||= File.expand_path("../Gemfile", __dir__)

require "bundler/setup"

begin
  require "bootsnap/setup"
rescue LoadError
  # Bootsnap is installed by bundle install. This keeps bin/rails usable before setup.
end
