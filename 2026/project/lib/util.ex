defmodule Util do
  @spec input(integer()) :: binary()
  def input(day) do
    File.read!("../../inputs/2026/#{day}.txt")
  end

  @spec naturals(integer()) :: Enumerable.t()
  def naturals(start \\ 0) do
    Stream.iterate(start, &(&1 + 1))
  end

  @spec heads(list(t)) :: list(list(t)) when t: var
  def heads(xs) do
    1..length(xs) |> Enum.map(&Enum.take(xs, &1))
  end
end
