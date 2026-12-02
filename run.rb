require_relative 'elevator'

if ARGV.empty?
  abort 'Usage: ruby run.rb START [DESTINATION ...]'
end

begin
  floors = ARGV.map { |floor| Integer(floor, 10) }
rescue ArgumentError
  abort 'Floors must be integers.'
end

puts "Total travel time: #{Elevator.travel_time(floors)}"
puts "Floors visited: #{floors.join(', ')}"
