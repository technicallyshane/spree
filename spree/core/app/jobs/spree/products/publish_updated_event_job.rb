module Spree
  module Products
    class PublishUpdatedEventJob < Spree::BaseJob
      queue_as Spree.queues.events

      def perform(product)
        product.publish_event("#{product.event_prefix}.updated")
      end
    end
  end
end
