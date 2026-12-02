require 'minitest/autorun'
require 'open3'
require 'rbconfig'
require_relative 'elevator'

class ElevatorTest < Minitest::Test
  def test_example
    assert_equal 560, Elevator.travel_time([12, 2, 9, 1, 32])
  end

  def test_movement
    assert_equal 40, Elevator.travel_time([1, 5])
    assert_equal 40, Elevator.travel_time([5, 1])
  end

  def test_no_movement
    assert_equal 0, Elevator.travel_time([5])
    assert_equal 0, Elevator.travel_time([5, 5])
  end

  def test_invalid_input
    _, error, status = Open3.capture3(RbConfig.ruby, File.join(__dir__, 'elevator.rb'), 'abc')
    refute status.success?
    assert_includes error, 'Floors must be integers.'
  end
end
