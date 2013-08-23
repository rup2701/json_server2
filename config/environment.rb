# Load the rails application
require File.expand_path('../application', __FILE__)

# Initialize the rails application
JsonServer2::Application.initialize!
Rails.logger.level = 0