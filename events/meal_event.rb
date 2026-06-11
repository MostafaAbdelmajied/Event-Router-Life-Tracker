# frozen_string_literal: true

require_relative 'event'

# Represents a meal / eating event.
# Carries an extra meal_type and calories attribute specific to meals.
class MealEvent < Event
  attr_reader :meal_type, :calories

  # @param meal_type [String] e.g., "Breakfast", "Lunch", "Dinner", "Snack"
  # @param calories  [Integer] estimated calories consumed
  def initialize(description:, duration:, meal_type:, calories:, timestamp: Time.now)
    super(description: description, duration: duration, timestamp: timestamp)
    @meal_type = meal_type
    @calories  = calories
  end
end
