# config/initializers/credentials.rb

require Rails.root.join("lib/feature_override_configuration")

Rails.application.creds = ActiveSupport::CombinedConfiguration.new(
  FeatureOverrideConfiguration.new,   # Request-scoped first
  Rails.application.envs,             # Then ENV
  Rails.application.credentials       # Then encrypted file
)
