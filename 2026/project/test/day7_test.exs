defmodule Day7Test do
  use ExUnit.Case

  test "one" do
    assert Day7.one("""
           A is at 10606,13707
           B is +17,-161 from A
           C is -91,+60 from D
           E is at 10379,13888
           G is +0,-0 from H
           SHOVEL is between F and C
           F is at 9960,13817
           D is between E and B
           """) == {10185, 13797}
  end

  test "two" do
    assert Day7.two("""
           A is at 0,0
           A is between SHOVEL and X
           SHOVEL is +10,+10 from X
           """) == {-5, -5}
  end
end
