class HiController < ApplicationController
  def index
    render plain: "Hi, World!"
  end

  private

  def check_flags
    unless FeatureFlags.enabled?(:hi)
      render plain: "Hi feature is disabled", status: :forbidden
    end
  end
end
