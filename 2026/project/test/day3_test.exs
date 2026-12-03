defmodule Day3Test do
  use ExUnit.Case

  test "one" do
    assert Day3.one("""
           .##..
           .##.#
           .....
           #.##.
           ..##.
           """) == 2

    assert Day3.one("""
           #.#.#
           .....
           #.#.#
           .....
           #.#.#
           """) == 5

    assert Day3.one("""
           #####
           #####
           #####
           #####
           #####
           """) == 30
  end

  test "two" do
    assert Day3.two("""
           ..#....
           ....#..
           .#....#
           ...#...
           #....#.
           ..#....
           ....#..
           """) == 6
  end
end
