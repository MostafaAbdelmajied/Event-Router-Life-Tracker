# frozen_string_literal: true

# Abstract base class for all event handlers (outputs).
# Defines the common interface that every concrete handler must implement.
# The EventRouter depends only on this abstraction, not on concrete handlers.
class Handler
  # Defines the shared interface that all handlers must implement.
  # Raises NotImplementedError to enforce the contract at runtime.
  # Any class that inherits from Handler but forgets to override handle(event)
  # will fail loudly instead of silently doing nothing.
  def handle(event)
    raise NotImplementedError, "Subclasses must implement handle"
  end
end
