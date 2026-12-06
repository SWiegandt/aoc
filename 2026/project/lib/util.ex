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

defmodule RegexCase do
  defmacro regex_case(string, do: lines) do
    new_lines =
      Enum.map(lines, fn {:->, context, [[regex], result]} ->
        condition = quote do: String.match?(unquote(string), unquote(regex))
        {:->, context, [[condition], result]}
      end)

    # Base case if nothing matches; "cond" complains otherwise.
    base_case = quote do: (true -> nil)
    new_lines = new_lines ++ base_case

    quote do
      cond do
        unquote(new_lines)
      end
    end
  end
end
