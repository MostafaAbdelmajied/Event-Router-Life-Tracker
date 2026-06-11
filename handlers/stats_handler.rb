# frozen_string_literal: true

require_relative 'handler'
require_relative '../events/study_event'
require_relative '../events/work_event'
require_relative '../events/exercise_event'
require_relative '../events/meal_event'

# Maintains and prints a statistics summary of all events.
class StatsHandler < Handler
  def initialize
    @total_events = 0
    @total_study_minutes = 0
    @total_work_minutes = 0
    @total_exercise_minutes = 0
    @total_meals = 0
  end

  def handle(event)
    @total_events += 1

    case event
    when StudyEvent
      @total_study_minutes += event.duration
    when WorkEvent
      @total_work_minutes += event.duration
    when ExerciseEvent
      @total_exercise_minutes += event.duration
    when MealEvent
      @total_meals += 1
    end

    print_summary
  end

  private

  def print_summary
    puts
    puts "--- Statistics Summary ---"
    puts "Total events:           #{@total_events}"
    puts "Total study minutes:    #{@total_study_minutes}"
    puts "Total work minutes:     #{@total_work_minutes}"
    puts "Total exercise minutes: #{@total_exercise_minutes}"
    puts "Total meals logged:     #{@total_meals}"
    puts "--------------------------"
  end
end
