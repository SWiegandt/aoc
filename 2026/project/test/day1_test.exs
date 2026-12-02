defmodule Day1Test do
  use ExUnit.Case

  @test_input """
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """

  test "one" do
    assert Day1.one(@test_input) == 186_276
  end

  test "two" do
    assert Day1.two(@test_input) == 193_050
  end
end
