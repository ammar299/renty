ENV["BUNDLE_GEMFILE"] ||= File.expand_path("../Gemfile", __dir__)
# config/boot.rb or an initializer (only needed if Rails can’t find SECRET_KEY_BASE)
ENV['SECRET_KEY_BASE'] ||= ENV['SECRET_KEY_BASE'] || 'fallback dev key'


require "bundler/setup" # Set up gems listed in the Gemfile.
require "bootsnap/setup" # Speed up boot time by caching expensive operations.
