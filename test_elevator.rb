require 'minitest/autorun'
require_relative 'elevator'

class ElevatorTest < Minitest::Test
  def test_multiple_stops
    assert_equal 560, Elevator.travel_time([12, 2, 9, 1, 32])
  end

  def test_moving_up_and_down
    assert_equal 40, Elevator.travel_time([1, 5])
    assert_equal 40, Elevator.travel_time([5, 1])
  end

  def test_no_movement
    assert_equal 0, Elevator.travel_time([5, 5])
    assert_equal 0, Elevator.travel_time([5])
  end
end
