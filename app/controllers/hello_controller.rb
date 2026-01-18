class HelloController < ApplicationController
  def index
    render plain: "Hello, World!"
  end

  private

  def check_flags
    unless FeatureFlags.enabled?(:hello)
      render plain: "Hello feature is disabled", status: :forbidden
    end
  end
end
