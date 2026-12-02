# Elevator Simulator

A small Ruby script that calculates how long an elevator takes to visit a list of floors.

## Running it

With Ruby 3 installed:

```sh
ruby elevator.rb 12 2 9 1 32
```

```
Total travel time: 560
Floors visited: 12, 2, 9, 1, 32
```

The first number is the starting floor, followed by the stops in order.

## Tests

```sh
ruby test_elevator.rb
```

If needed, install Minitest with `gem install minitest`.

## Notes

Each floor takes 10 time units to travel. Zero and negative floors are allowed, and repeated stops add no time. The output includes the starting floor. With no stops, travel time is zero.

This only models one elevator. Door delays, acceleration, floor limits and new requests during a trip aren't included.
