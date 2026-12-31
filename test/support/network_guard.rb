require "net/http"

# Records and blocks outbound HTTP made through Net::HTTP (which Geocoder uses)
# inside a NetworkGuard.block { ... } block.
module NetworkGuard
  class Blocked < StandardError; end

  class << self
    attr_reader :attempts

    def block
      @attempts = []
      @blocked = true
      yield
    ensure
      @blocked = false
    end

    def blocked?
      @blocked
    end
  end

  module Patch
    def start(*)
      if NetworkGuard.blocked?
        NetworkGuard.attempts << address
        raise NetworkGuard::Blocked, "network access attempted: #{address}"
      end
      super
    end
  end
end

Net::HTTP.prepend(NetworkGuard::Patch)
