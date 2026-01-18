class ApplicationController < ActionController::Base
  before_action :check_flags
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  private

  def check_flags
    # Default implementation does nothing.
    # Individual controllers can override this method to check specific feature flags.
    raise NotImplementedError, "Subclasses must implement the check_flags method"
  end
end
