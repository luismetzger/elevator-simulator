# Elevator Simulator

A simple elevator simulator written in Ruby.

## Usage

```bash
ruby run.rb 12 2 9 1 32
```

Output:

```
Total travel time: 560
Floors visited: 12, 2, 9, 1, 32
```

The first argument is the starting floor, followed by the requested stops.

## Tests

```bash
ruby test_elevator.rb
```

If Minitest isn't installed, run `gem install minitest`.

## Notes

- Each floor takes 10 time units.
- Floors are visited in the order provided.
- Zero and negative floors are supported.
- Door delays, floor limits and multiple elevators are not implemented.
