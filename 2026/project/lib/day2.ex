defmodule Day2 do
  @cycle "roygbv" |> String.graphemes() |> Enum.with_index() |> Enum.into(%{})
  @spec cycle() :: map()
  defp cycle, do: @cycle

  @spec process_input(binary()) :: [String.grapheme()]
  defp process_input(input) do
    input |> String.trim() |> String.graphemes()
  end

  @spec cycle_distance(String.grapheme(), String.grapheme()) :: integer()
  defp cycle_distance(a, b) do
    Integer.mod(cycle()[b] - cycle()[a] - 1, 6) + 1
  end

  @spec one(String.t()) :: integer()
  def one(input) do
    input
    |> process_input()
    |> Enum.reduce({0, "r"}, fn c, {sum, current} -> {sum + cycle_distance(current, c), c} end)
    |> elem(0)
  end

  @spec two(String.t()) :: integer()
  def two(input) do
    input = process_input(input)

    0..(length(input) - 1)
    |> Enum.reduce({0, "r", input}, fn _, {sum, current, rest} ->
      next_char =
        rest
        |> Enum.uniq()
        |> Enum.map(fn next -> {cycle_distance(current, next), next} end)
        |> Enum.max_by(&elem(&1, 0))
        |> elem(1)

      {sum + cycle_distance(current, next_char), next_char, rest -- [next_char]}
    end)
    |> elem(0)
  end

  def main() do
    input = Util.input(2)
    IO.puts(one(input))
    IO.puts(two(input))
  end
end
