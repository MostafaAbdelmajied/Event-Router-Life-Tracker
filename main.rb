# frozen_string_literal: true

require_relative 'router/event_router'
require_relative 'handlers/console_handler'
require_relative 'handlers/file_handler'
require_relative 'handlers/stats_handler'
require_relative 'events/study_event'
require_relative 'events/work_event'
require_relative 'events/exercise_event'
require_relative 'events/meal_event'

# Entry point for the LifeTrack CLI application.
# 
# Architecture:
# - EventRouter (Observer Pattern): notifies all subscribed handlers when an event occurs.
# - Handler hierarchy (Strategy Pattern): each handler is a swappable algorithm for processing events.
# - Event hierarchy: clean domain model with shared and specific attributes.

# --- Helper Methods ---

def prompt(label)
  print "#{label}: "
  gets.chomp.strip
end

def positive_integer(label)
  loop do
    print "#{label}: "
    input = gets.chomp.strip
    if input =~ /^\d+$/ && input.to_i > 0
      return input.to_i
    end
    puts "  Invalid input. #{label} must be a positive whole number. Please try again."
  end
end

def display_menu
  puts
  puts "=== LifeTrack ==="
  puts "1. Log a work session"
  puts "2. Log a study session"
  puts "3. Log an exercise session"
  puts "4. Log a meal"
  puts "5. Exit"
  puts
end

def log_work_session(router)
  description = prompt("Description")
  duration = positive_integer("Duration (minutes)")

  event = WorkEvent.new(description: description, duration: duration)
  router.dispatch(event)

  puts "Event logged."
end

def log_study_session(router)
  description = prompt("Description")
  duration = positive_integer("Duration (minutes)")

  event = StudyEvent.new(description: description, duration: duration)
  router.dispatch(event)

  puts "Event logged."
end

def log_exercise_session(router)
  description = prompt("Description")
  duration = positive_integer("Duration (minutes)")
  calories = positive_integer("Calories burned")

  event = ExerciseEvent.new(description: description, duration: duration, calories_burned: calories)
  router.dispatch(event)

  puts "Event logged."
end

def log_meal(router)
  description = prompt("Description")
  meal_type = prompt("Meal type (e.g., Breakfast, Lunch, Dinner, Snack)")
  calories = positive_integer("Calories consumed")
  duration = positive_integer("Duration (minutes)")

  event = MealEvent.new(description: description, duration: duration, meal_type: meal_type, calories: calories)
  router.dispatch(event)

  puts "Event logged."
end

# --- Main Application ---

router = EventRouter.new

router.subscribe(ConsoleHandler.new)
router.subscribe(FileHandler.new)
router.subscribe(StatsHandler.new)

loop do
  display_menu

  print "Choose an option: "
  choice = gets.chomp.strip

  case choice
  when '1'
    log_work_session(router)
  when '2'
    log_study_session(router)
  when '3'
    log_exercise_session(router)
  when '4'
    log_meal(router)
  when '5'
    puts "Goodbye!"
    break
  else
    puts "Invalid option. Please choose 1–5."
  end
end
