# frozen_string_literal: true

require_relative 'handler'

# Prints formatted events to the terminal.
class ConsoleHandler < Handler
  def handle(event)
    puts "[#{event.formatted_time}] #{event_type(event)} — #{event.description} (#{event.duration} min)"
  end

  private

  def event_type(event)
    event.class.name.gsub(/Event$/, '').upcase
  end
end
