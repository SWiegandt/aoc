defmodule Util do
  @spec input(integer()) :: binary()
  def input(day) do
    File.read!("../../inputs/2026/#{day}.txt")
  end
end
