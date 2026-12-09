defmodule Day8 do
  defp get_password_char(seed, n) do
    seed_length = String.length(seed)

    if n - 1 < seed_length do
      String.at(seed, n - 1)
    else
      target_step = (-1 / 2 + :math.sqrt(1 / 4 + 2 * (n - seed_length))) |> :math.ceil()

      target_char =
        (2 * target_step - 1 - (n - (seed_length + target_step * (target_step - 1) / 2) - 1))
        |> round()

      get_password_char(seed, target_char)
    end
  end

  defp get_password(seed, start, length) do
    start..(start + length - 1)
    |> Enum.map(&get_password_char(seed, &1))
    |> List.to_string()
  end

  def one(opts) do
    get_password(opts[:seed], String.to_integer(opts[:start]), String.to_integer(opts[:length]))
  end

  def two(opts) do
    get_password(
      opts[:seed],
      String.to_integer(opts[:start]) + 100_000_000_000_000,
      String.to_integer(opts[:length])
    )
  end

  def main() do
    input = Util.input(8)

    opts =
      input
      |> String.trim()
      |> String.split("\n")
      |> Enum.map(&(String.split(&1) |> List.last()))
      |> Enum.zip_with([:seed, :start, :length], &{&2, &1})

    IO.puts(one(opts))
    IO.puts(two(opts))
  end
end
