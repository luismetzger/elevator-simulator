class Elevator
  TIME_PER_FLOOR = 10

  def self.travel_time(floors)
    floors.each_cons(2).sum do |from, to|
      (to - from).abs * TIME_PER_FLOOR
    end
  end
end
