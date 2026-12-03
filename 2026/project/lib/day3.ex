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
    Enum.map(map, fn
      {y_, x_} when y_ == y + rotation and x_ > x ->
        if Enum.member?(map, {y + (x_ - x), x - rotation}) and
             Enum.member?(map, {y + (x_ - x) + rotation, x_ - rotation}) do
          1
        else
          0
        end

      _ ->
        0
    end)
  end

  @spec one(String.t()) :: integer()
  def one(input) do
    map = make_map(input)

    map
    |> Enum.flat_map(fn {y, x} -> count_squares(map, y, x) end)
    |> Enum.sum()
  end

  @spec two(String.t()) :: integer()
  def two(input) do
    map = make_map(input)
    map_size = input |> String.trim() |> String.count("\n")

    map
    |> Enum.flat_map(fn {y, x} ->
      Enum.flat_map(0..map_size, &count_squares(map, y, x, &1))
    end)
    |> Enum.sum()
  end

  def main() do
    input = Util.input(3)
    IO.puts(one(input))
    IO.puts(two(input))
  end
end
