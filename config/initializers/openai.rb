require "openai"
 
OpenAI.configure do |config|
  config.access_token = ENV.fetch("OPENAI_API_KEY")
  config.organization_id = ENV["OPENAI_ORGANIZATION_ID"] # optional
  config.request_timeout = 30 # optional
end 