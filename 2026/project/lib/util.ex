defmodule Util do
  @spec input(integer()) :: binary()
  def input(day) do
    File.read!("../../inputs/2026/#{day}.txt")
  end

  @spec naturals(integer()) :: Enumerable.t()
  def naturals(start \\ 0) do
    Stream.iterate(start, &(&1 + 1))
  end

  @spec forever(term(), fun()) :: term()
  def forever(acc, fun) do
    Enum.reduce_while(naturals(), acc, fn _, x -> fun.(x) end)
  end
end
