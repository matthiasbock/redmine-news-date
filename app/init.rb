# frozen_string_literal: true
require 'redmine'

# Log to check that the plugin is being loaded
Rails.logger.info 'Loading NewsDate plugin...'

Redmine::Plugin.register :news_date do
  name 'NewsDate Plugin'
  author 'Matthias Bock'
  description 'Allows to set a custom creation date when creating news'
  version '0.0.1'
  requires_redmine :version_or_higher => '4.0.0'
end

# Load patches
require_dependency File.expand_path('./controllers/news_controller_patch', __FILE__)
require_dependency File.expand_path('./models/news_model_patch', __FILE__)
