# frozen_string_literal: true

# require 'time'

# Base class for all life events.
# Holds shared data that every event type carries:
# - description: what the user was doing
# - timestamp:   when the event occurred
# - duration:    how long it lasted, in minutes
class Event
  attr_reader :description, :timestamp, :duration

  # @param description [String] what the user was doing
  # @param duration    [Integer] how long the event lasted, in minutes
  # @param timestamp   [Time] when the event occurred (defaults to now)
  def initialize(description:, duration:, timestamp: Time.now)
    @description = description
    @duration    = duration
    @timestamp   = timestamp
  end

  # Returns a human-readable string of the event's timestamp.
  def formatted_time
    timestamp.strftime("%Y-%m-%d %H:%M")
  end
end
