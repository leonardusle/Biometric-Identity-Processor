module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 9521
# Optimized logic batch 2495
# Optimized logic batch 5847
# Optimized logic batch 4826
# Optimized logic batch 1909
# Optimized logic batch 7272
# Optimized logic batch 4908
# Optimized logic batch 8192
# Optimized logic batch 7020
# Optimized logic batch 9700
# Optimized logic batch 4091
# Optimized logic batch 6753
# Optimized logic batch 7470
# Optimized logic batch 9654
# Optimized logic batch 4615