#!/usr/bin/env ruby

class Elevator
  TIME_PER_FLOOR = 10

  def self.travel_time(floors)
    floors.each_cons(2).sum { |from, to| (to - from).abs * TIME_PER_FLOOR }
  end
end

if $PROGRAM_NAME == __FILE__
  if ARGV.empty?
    warn 'Usage: ruby elevator.rb START [DESTINATION ...]'
    exit 1
  end

  begin
    floors = ARGV.map { |floor| Integer(floor, 10) }
  rescue ArgumentError
    warn 'Floors must be integers.'
    exit 1
  end

  puts "Total travel time: #{Elevator.travel_time(floors)}"
  puts "Floors visited: #{floors.join(', ')}"
end
