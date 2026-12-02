require_relative 'elevator'

abort 'Usage: ruby run.rb START [DESTINATION ...]' if ARGV.empty?

floors = ARGV.map { |floor| Integer(floor, 10, exception: false) }

abort 'Floors must be integers.' if floors.include?(nil)

puts "Total travel time: #{Elevator.travel_time(floors)}"
puts "Floors visited: #{floors.join(', ')}"
