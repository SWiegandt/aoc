defmodule Day8Test do
  use ExUnit.Case

  test "one" do
    assert Day8.one(seed: "abcde", start: "60", length: "8") == "dceacbed"
  end

  test "two" do
    assert Day8.two(seed: "abcde", start: "60", length: "8") == "edebcaac"
  end
end
