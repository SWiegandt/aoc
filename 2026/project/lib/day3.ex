defmodule Day3 do
  @spec make_map(String.t()) :: list()
  def make_map(input) do
    input
    |> String.trim()
    |> String.split("\n")
    |> Enum.with_index()
    |> Enum.flat_map(fn {xs, y} ->
      xs
      |> String.codepoints()
      |> Enum.with_index()
      |> Enum.filter(fn {c, _} -> c == "#" end)
      |> Enum.map(fn {_, x} -> {y, x} end)
    end)
  end

  @spec count_squares(list(), integer(), integer(), integer()) :: integer()
  defp count_squares(map, y, x, rotation \\ 0) do
    for {y_, x_} <- map,
        y_ == y + rotation,
        x_ > x,
        Enum.member?(map, {y + (x_ - x), x - rotation}),
        Enum.member?(map, {y + (x_ - x) + rotation, x_ - rotation}),
        reduce: 0 do
      acc -> acc + 1
    end
  end

  @spec one(String.t()) :: integer()
  def one(input) do
    map = make_map(input)

    for {y, x} <- map, reduce: 0 do
      acc -> acc + count_squares(map, y, x)
    end
  end

  @spec two(String.t()) :: integer()
  def two(input) do
    map = make_map(input)
    map_size = input |> String.trim() |> String.count("\n")

    for {y, x} <- map, rotation <- 0..map_size, reduce: 0 do
      acc -> acc + count_squares(map, y, x, rotation)
    end
  end

  def main() do
    input = Util.input(3)
    IO.puts(one(input))
    IO.puts(two(input))
  end
end
