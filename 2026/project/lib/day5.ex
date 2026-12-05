defmodule Day5 do
  @spec truncate(fun()) :: fun()
  defp truncate(op), do: &if((r = op.(&1)) >= 10000, do: &1, else: r)

  @spec translate_operation(String.t()) :: fun()
  defp translate_operation(key) do
    cond do
      r = Regex.named_captures(~r"\[(?<P>\d+)\]", key) ->
        truncate(fn
          0 -> String.to_integer(r["P"])
          acc -> 10 * acc + String.to_integer(r["P"])
        end)

      r = Regex.named_captures(~r"\[\*(?<P>\d+)\]", key) ->
        truncate(&(String.to_integer(r["P"]) * &1))

      r = Regex.named_captures(~r"\[/(?<P>\d+)\]", key) ->
        &Integer.floor_div(&1, String.to_integer(r["P"]))

      r = Regex.named_captures(~r"\[(?<A>\d)->(?<B>\d)\]", key) ->
        &(Integer.to_string(&1) |> String.replace(r["A"], r["B"]) |> String.to_integer())

      Regex.match?(~r"\[oct\]", key) ->
        truncate(&(Integer.to_string(&1, 8) |> String.to_integer()))

      Regex.match?(~r"\[bksp\]", key) ->
        &case Integer.to_string(&1) |> String.slice(0..-2//1) do
          "" -> 0
          s -> String.to_integer(s)
        end
    end
  end

  @spec operations(String.t()) :: list(fun())
  defp operations(input), do: input |> String.split() |> Enum.map(&translate_operation/1)

  @spec run_ops(integer(), String.t()) :: integer()
  defp run_ops(iterations, input) do
    ops = operations(input)

    Enum.reduce_while(iterations, MapSet.new([0]), fn _, state ->
      update = MapSet.new(for n <- state, op <- ops, do: op.(n))

      if MapSet.subset?(update, state) do
        {:halt, state}
      else
        {:cont, MapSet.union(state, update)}
      end
    end)
    |> Enum.sum()
  end

  @spec one(String.t()) :: integer()
  def one(input) do
    run_ops(1..3, input)
  end

  @spec two(String.t()) :: integer()
  def two(input) do
    run_ops(Util.naturals(), input)
  end

  def main() do
    input = Util.input(5)
    IO.puts(one(input))
    IO.puts(two(input))
  end
end
