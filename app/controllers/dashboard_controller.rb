class DashboardController < ApplicationController
  def index
    render plain: "I'm the Dashboard!"
  end

  private

  def check_flags
    unless FeatureFlags.enabled?(:dashboard)
      render plain: "Dashboard feature is disabled", status: :forbidden
    end
  end
end
