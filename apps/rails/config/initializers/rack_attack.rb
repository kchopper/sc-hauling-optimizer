if defined?(Rack::Attack)
  Rack::Attack.cache.store = ActiveSupport::Cache::MemoryStore.new

  # Throttle requests to 60 reqs / 60s per IP by default
  Rack::Attack.throttle('req/ip', limit: 60, period: 60) { |req| req.ip }
end

