# frozen_string_literal: true
# This patch extends the News model if needed for validations or defaults
module NewsDateModel
  def self.included(base)
    base.class_eval do
      Rails.logger.info 'NewsDateModel loaded: News model extended.'

      # Example: skip overriding created_on if present
      before_create :preserve_created_on

      def preserve_created_on
        Rails.logger.info 'NewsDateModel: preserve_created_on callback triggered.'
        self.created_on = self.created_on.presence || Time.now
      end
    end
  end
end

# Apply the patch
Rails.logger.info 'Including NewsDateModel into News model...'
News.send(:include, NewsDateModel) unless News.included_modules.include?(NewsDateModel)
