defmodule Day4 do
  @spec barcode_min_length(list(String.codepoint())) :: integer()
  defp barcode_min_length(barcode) do
    1..length(barcode)
    |> Stream.map(&check_instruction_length(barcode, &1))
    |> Enum.find(&(&1 != :error))
  end

  @spec check_instruction_length(list(String.codepoint()), integer()) :: integer() | :error
  defp check_instruction_length(barcode, instruction_length) do
    case barcode
         |> Enum.chunk_every(instruction_length)
         |> Enum.reduce_while(Stream.repeatedly(fn -> "?" end), &update_instruction/2) do
      :error -> :error
      _ -> instruction_length
    end
  end

  @spec update_instruction(list(String.codepoint()), list(String.codepoint())) :: tuple()
  defp update_instruction(test, instruction) do
    updated =
      Stream.zip(test, instruction)
      |> Enum.reduce_while([], fn
        {a, "?"}, acc -> {:cont, [a | acc]}
        {"?", b}, acc -> {:cont, [b | acc]}
        {a, a}, acc -> {:cont, [a | acc]}
        {_, _}, _ -> {:halt, :error}
      end)

    case updated do
      :error -> {:halt, :error}
      _ -> {:cont, Enum.reverse(updated)}
    end
  end

  @spec one(String.t()) :: integer()
  def one(input) do
    input
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.codepoints/1)
    |> Enum.map(&barcode_min_length/1)
    |> Enum.sum()
  end

  @spec two(String.t()) :: integer()
  def two(input) do
    input
    |> String.trim()
    |> String.replace("\n", "")
    |> String.codepoints()
    |> barcode_min_length()
  end

  def main() do
    input = Util.input(4)
    IO.puts(one(input))
    IO.puts(two(input))
  end
end
