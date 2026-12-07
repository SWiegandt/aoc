defmodule Day7 do
  def parse_equation(equation) do
    cond do
      r = Regex.named_captures(~r"(?<L>\w+) is at (?<X>\d+),(?<Y>\d+)", equation) ->
        [
          {
            :pos,
            {{:x, r["L"]}, String.to_integer(r["X"])}
          },
          {
            :pos,
            {{:y, r["L"]}, String.to_integer(r["Y"])}
          }
        ]

      r =
          Regex.named_captures(
            ~r"(?<L>\w+) is (?<X>[+\-]\d+),(?<Y>[+\-]\d+) from (?<Q>\w+)",
            equation
          ) ->
        [
          {
            :translate,
            {{:x, r["L"]}, {:x, r["Q"]}, String.to_integer(r["X"])}
          },
          {
            :translate,
            {{:y, r["L"]}, {:y, r["Q"]}, String.to_integer(r["Y"])}
          }
        ]

      r =
          Regex.named_captures(
            ~r"(?<L>\w+) is between (?<Q>\w+) and (?<R>\w+)",
            equation
          ) ->
        [
          {
            :between,
            {{:x, r["L"]}, {:x, r["Q"]}, {:x, r["R"]}}
          },
          {
            :between,
            {{:y, r["L"]}, {:y, r["Q"]}, {:y, r["R"]}}
          }
        ]
    end
  end

  def row_echelon(matrix, col \\ 0)

  def row_echelon([], _), do: []

  def row_echelon(matrix, col) do
    [pivot_row | rest] =
      matrix |> Enum.sort_by(&abs(Enum.at(&1, col)), :desc)

    pivot = Enum.at(pivot_row, col)

    if pivot != 0 do
      pivot_row = Enum.map(pivot_row, &(&1 / pivot))

      rest =
        rest
        |> Enum.map(fn row ->
          scale = Enum.at(row, col)

          row
          |> Enum.drop(1)
          |> Enum.zip_with(pivot_row |> Enum.drop(1), fn v, w -> v - w * scale end)
        end)

      [pivot_row | row_echelon(rest) |> Enum.map(&[0 | &1])]
    else
      row_echelon(matrix, col + 1)
    end
  end

  def eliminate([], _), do: nil

  def eliminate(matrix = [x | _], index) do
    current_index = Enum.find_index(x, &(&1 != 0))

    if index == current_index do
      List.last(x) |> round()
    else
      matrix
      |> Enum.map(fn row ->
        scale = Enum.at(row, current_index)
        Enum.zip_with(row, x, &(&1 - &2 * scale))
      end)
      |> Enum.drop(1)
      |> eliminate(index)
    end
  end

  def solve(input, location) do
    variables =
      input
      |> String.trim()
      |> String.split()
      |> Enum.filter(&String.match?(&1, ~r"^[A-Z]+$"))
      |> Enum.uniq()
      |> Enum.flat_map(&[{:x, &1}, {:y, &1}])

    equations =
      input
      |> String.trim()
      |> String.split("\n")
      |> Enum.flat_map(&parse_equation/1)

    a =
      Enum.map(equations, fn equation ->
        Enum.map(variables, fn var ->
          case equation do
            {:pos, {v, _}} when v == var -> 1
            {:translate, {v, _, _}} when v == var -> 1
            {:translate, {_, v, _}} when v == var -> -1
            {:between, {v, _, _}} when v == var -> 2
            {:between, {_, v, w}} when v == var or w == var -> -1
            _ -> 0
          end
        end) ++
          [
            case equation do
              {:pos, {_, v}} -> v
              {:translate, {_, _, v}} -> v
              _ -> 0
            end
          ]
      end)

    loc_x = Enum.find_index(variables, &(&1 == {:x, location}))
    loc_y = Enum.find_index(variables, &(&1 == {:y, location}))

    reduced = row_echelon(a) |> Enum.reverse()
    {reduced |> eliminate(loc_x), reduced |> eliminate(loc_y)}
  end

  def one(input) do
    solve(input, "SHOVEL")
  end

  def two(input) do
    solve(input, "X")
  end

  def main() do
    input = Util.input(7)
    IO.inspect(one(input))
    IO.inspect(two(input))
  end
end
