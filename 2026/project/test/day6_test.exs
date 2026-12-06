defmodule Day6Test do
  use ExUnit.Case

  test "one" do
    assert Day6.one("""
           7-8
           6-9,8
           1-4,6
           5-7,6,2
           9-2,4
           3-1
           8-3
           """) == 6
  end

  test "two" do
    assert Day6.two(
             """
             7-8
             6-9,8
             1-4,6
             5-7,6,2
             9-2,4
             3-1
             8-3
             """,
             7,
             {11, 20},
             {10, 22},
             {12, 20}
           ) == {12, 22}
  end
end
