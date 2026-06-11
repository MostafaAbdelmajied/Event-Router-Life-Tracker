# frozen_string_literal: true

require_relative 'event'

# Represents a study session event.
# Inherits from Event to carry shared life-event data.
class StudyEvent < Event
  # Study-specific attributes are not needed yet;
  # the base Event carries description, duration, and timestamp.
end
