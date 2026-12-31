# Keeps the hosted demo read-only. Enabled with config.x.read_only_demo
# (on by default in production; set READ_ONLY_DEMO=false to turn it off).
#
# Every request that could change data is refused, whichever controller or
# engine would handle it (including Active Storage uploads), except logging in
# and out. GET requests routed to a write action are refused too. A refused
# request is redirected back with a flash message in the app's existing alert.
class ReadOnlyDemo
  MESSAGE = "This is a read-only demo, so changes aren't saved.".freeze

  # [controller, action] pairs that may change state.
  ALLOWED = [%w[sessions create], %w[sessions destroy]].freeze

  # Actions that write, refused even when reached with GET.
  WRITE_ACTIONS = %w[create update destroy delete_file delete_inquiry add_to_wishlist].freeze

  def initialize(app)
    @app = app
  end

  def call(env)
    return @app.call(env) unless Rails.configuration.x.read_only_demo

    request = ActionDispatch::Request.new(env)
    permitted?(request) ? @app.call(env) : refuse(request)
  end

  private

  def permitted?(request)
    route = recognize(request)
    target = route && [route[:controller], route[:action]]
    return true if ALLOWED.include?(target)
    return false unless request.get? || request.head?

    target.nil? || !WRITE_ACTIONS.include?(target.last)
  end

  def recognize(request)
    Rails.application.routes.recognize_path(request.path, method: request.request_method)
  rescue ActionController::RoutingError
    nil
  end

  def refuse(request)
    request.flash[:warning] = MESSAGE
    request.commit_flash
    [303, { "location" => back_path(request), "content-type" => "text/html" }, []]
  end

  # Only redirect back within this site.
  def back_path(request)
    referer = URI.parse(request.referer.to_s)
    referer.host == request.host && referer.path.present? ? referer.request_uri : "/"
  rescue URI::InvalidURIError
    "/"
  end
end
