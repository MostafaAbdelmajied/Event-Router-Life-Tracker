# frozen_string_literal: true

require_relative 'event'

# Represents a workout / exercise event.
# Carries an extra calories_burned attribute specific to exercise.
class ExerciseEvent < Event
  attr_reader :calories_burned

  # @param calories_burned [Integer] estimated calories burned
  def initialize(description:, duration:, calories_burned:, timestamp: Time.now)
    super(description: description, duration: duration, timestamp: timestamp)
    @calories_burned = calories_burned
  end
end
