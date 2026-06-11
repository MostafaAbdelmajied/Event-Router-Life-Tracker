# frozen_string_literal: true

# Routes dispatched events to all registered handlers.
# Implements the Observer pattern: handlers subscribe to the router,
# and the router notifies each handler when an event is dispatched.
# The router remains completely independent from concrete handlers and events.
class EventRouter
  # Initializes a new EventRouter with an empty list of subscribed handlers.
  def initialize
    @handlers = []
  end

  # Adds a handler to the subscription list so that it will receive future events.
  # @param handler [Object] any object that responds to `handle(event)`
  def subscribe(handler)
    @handlers << handler
  end

  # Removes a handler from the subscription list so that it will no longer receive events.
  # @param handler [Object] the handler to remove
  def unsubscribe(handler)
    @handlers.delete(handler)
  end

  # Notifies all subscribed handlers by calling `handle(event)` on each one.
  # The router does not inspect or modify the event; it simply forwards the event
  # to every handler that has subscribed.
  # @param event [Object] the event object to dispatch to all handlers
  def dispatch(event)
    @handlers.each do |handler|
      handler.handle(event)
    end
  end
end
