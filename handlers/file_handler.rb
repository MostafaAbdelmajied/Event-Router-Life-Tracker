# frozen_string_literal: true

require_relative 'handler'

# Appends formatted events to a log file (logs/activities.log).
class FileHandler < Handler
  def initialize(log_path: nil)
    @log_path = log_path || File.expand_path('../logs/activities.log', __dir__)
    puts("#{@log_path}")
  end

  def handle(event)
    File.open(@log_path, 'a') do |file|
      file.puts "[#{event.formatted_time}] #{event_type(event)} — #{event.description} (#{event.duration} min)"
    end
  end

  private

  def event_type(event)
    event.class.name.gsub(/Event$/, '').upcase
  end
end
