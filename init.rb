# frozen_string_literal: true
require 'redmine'

# Log to check that the plugin is being loaded
Rails.logger.info 'Loading Redmine News Date plugin...'

Redmine::Plugin.register :redmine_news_date do
  name 'Redmine News Date Plugin'
  author 'ChatGPT'
  description 'Allows setting a custom created_on date when creating news.'
  version '0.0.1'
  requires_redmine :version_or_higher => '4.0.0'
end

# Load patches
require_dependency File.expand_path('../lib/news_controller_patch', __FILE__)
require_dependency File.expand_path('../lib/news_patch', __FILE__)
