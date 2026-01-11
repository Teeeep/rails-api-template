source 'https://rubygems.org'

gem 'pg', '~> 1.1'
gem 'puma', '>= 5.0'
gem 'rails', '~> 8.1.2'

# Rails 8 database-backed cache and job queue
gem 'solid_cache'
gem 'solid_queue'

gem 'bootsnap', require: false

# gem "bcrypt", "~> 3.1.7"  # has_secure_password
# gem "rack-cors"           # CORS support

group :development, :test do
  gem 'brakeman', require: false
  gem 'debug', platforms: %i[mri windows], require: 'debug/prelude'
  gem 'rspec-rails'
  gem 'rubocop', require: false
  gem 'rubocop-rails', require: false
  gem 'rubocop-rspec', require: false
end
