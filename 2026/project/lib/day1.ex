defmodule Day1 do
  @spec process_input(binary()) :: [integer()]
  defp process_input(input) do
    input |> String.trim() |> String.split("\n") |> Enum.map(&String.to_integer/1)
  end

  @spec get_product([String.t()], atom()) :: integer()
  defp get_product(input, sorter) do
    process_input(input)
    |> Enum.group_by(& &1)
    |> Enum.map(fn {k, v} -> {k, length(v)} end)
    |> Enum.sort_by(fn {_, v} -> v end, sorter)
    |> Enum.take(3)
    |> Enum.map(fn {k, _} -> k end)
    |> Enum.product()
  end

  @spec one([String.t()]) :: integer()
  def one(input) do
    get_product(input, :desc)
  end

  @spec two([String.t()]) :: integer()
  def two(input) do
    get_product(input, :asc)
  end

  def main() do
    input = Util.input(1)
    IO.puts(one(input))
    IO.puts(two(input))
  end
end
