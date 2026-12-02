defmodule Day2Test do
  use ExUnit.Case

  test "one" do
    assert Day2.one("obbvb") == 16
  end

  test "two" do
    assert Day2.two("rybryb") == 32
  end
end
