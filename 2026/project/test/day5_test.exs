defmodule Day5Test do
  use ExUnit.Case

  test "one" do
    assert Day5.one("""
           [9] [*9] [/2] [1->9] [oct] [bksp]
           """) == 4268
  end

  test "two" do
    assert Day5.two("""
           [9] [*9] [/2] [1->9] [oct] [bksp]
           """) == 35_332_647
  end
end
