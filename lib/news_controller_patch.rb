# frozen_string_literal: true
# This patch extends the NewsController to allow the created_on parameter
module NewsControllerPatch
  def self.included(base)
    base.class_eval do
      # Alias the original news_params method to inject created_on
      alias_method :original_news_params, :news_params

      def news_params
        Rails.logger.info 'NewsControllerPatch: permitting created_on parameter.'
        params.require(:news).permit(:title, :summary, :description, :created_on)
      end
    end
  end
end

# Apply the patch
Rails.logger.info 'Patching NewsController with NewsControllerPatch...'
NewsController.send(:include, NewsControllerPatch) unless NewsController.included_modules.include?(NewsControllerPatch)
