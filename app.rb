require "bundler/setup"

# Load the appropriate gem groups based on environment
if ENV['RACK_ENV'] == 'production' || ENV['RENDER']
  Bundler.require(:default, :production)
else
  Bundler.require(:default, :development)
end

require "sinatra"
require "sinatra/json"
require "i18n"
require "i18n/backend/fallbacks"

# Development-only configuration
configure :development do
  require "sinatra/reloader"
end

# Setup i18n
I18n::Backend::Simple.include(I18n::Backend::Fallbacks)
I18n.load_path += Dir[File.join(File.dirname(__FILE__), 'locales', '*.yml')]
I18n.default_locale = :en

configure do
  # Enable sessions
  enable :sessions
  set :session_secret, ENV.fetch('SESSION_SECRET') { SecureRandom.hex(64) }
  
  # Define example users
  set :users, [
    { id: 1, name: "Alice", email: "alice@example.com" },
    { id: 2, name: "Bob", email: "bob@example.com" },
    { id: 3, name: "Carol", email: "carol@example.com" }
  ]
end

# Set locale from session before each request
before do
  I18n.locale = session[:locale] || I18n.default_locale
end

helpers do
  # Shortcut for I18n translations
  def t(key)
    I18n.t(key)
  end
end

# Main page
get "/" do
  @time = Time.now # Server-side current time
  erb :index
end

# Users page
get "/users" do
  @users = settings.users
  erb :users
end

# API endpoint for users
get "/api/users" do
  json settings.users
end

# Handle message form submission (POST)
post "/message" do
  @message = params[:message]
  # Redirect to GET /message to avoid form resubmission issues
  redirect "/message?message=#{URI.encode_www_form_component(@message)}"
end

# Display submitted message (GET)
get "/message" do
  @message = params[:message]
  @time = Time.now # Server-side current time
  erb :index
end

# Change language and store in session
get "/lang/:locale" do
  locale = params[:locale].to_sym
  if [:en, :ru].include?(locale)
    session[:locale] = locale    # Save chosen locale in session
    I18n.locale = locale
  end
  redirect request.referer || "/" # Redirect back or to home
end
