require_relative "boot"

require "rails"
# Carrega apenas os frameworks necessários para a API (sem action_view/erb)
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "action_mailer/railtie"
require "rails/test_unit/railtie"

Bundler.require(*Rails.groups)

module RubyPay
  class Application < Rails::Application
    config.load_defaults 7.1

    # Modo API-only (sem views HTML/ERB e sem sessão por cookies)
    config.api_only = true

    config.generators do |g|
      g.orm :active_record, primary_key_type: :uuid
      g.test_framework :rspec
    end
  end
end
