# frozen_string_literal: true

source 'https://rubygems.org'
ruby '~> 3.2.2'

gem 'devise', '~> 4.9'
gem 'devise-guests', require: 'devise-guests'
gem 'importmap-rails'
gem 'puma', '>= 5.0'
gem 'rails', '~> 7.1.6'
gem 'sprockets-rails'
gem 'stimulus-rails'

group :development, :test do
  gem 'mysql2', '~> 0.5'
  gem 'capybara' # E2Eテスト用のDSL
  gem 'debug', platforms: %i[mri]
  gem 'factory_bot_rails'
  gem 'rspec-rails', '~> 7.0'
  gem 'rubocop', require: false
  gem 'rubocop-performance', require: false
  gem 'rubocop-rails', require: false
  gem 'selenium-webdriver' # ブラウザ操作用ドライバ
end

group :development do
  gem 'bullet'
end

group :test do
  gem 'shoulda-matchers', '~> 5.0' # ← この行を追加します
  gem 'simplecov', require: false
end 

group :production do
  gem 'pg'
end
