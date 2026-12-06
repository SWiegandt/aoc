defmodule Day6 do
  @typep coord() :: {integer(), integer()}

  @spec create_graph(String.t()) :: map()
  defp create_graph(input) do
    input
    |> String.trim()
    |> String.split("\n")
    |> Enum.flat_map(fn row ->
      [node, connections] = String.split(row, "-")

      connections
      |> String.split(",")
      |> Enum.map(&{String.to_integer(node), String.to_integer(&1)})
    end)
    |> Enum.reduce(%{}, fn {p, q}, acc ->
      acc
      |> Map.update(p, MapSet.new([q]), &MapSet.put(&1, q))
      |> Map.update(q, MapSet.new([p]), &MapSet.put(&1, p))
    end)
  end

  @spec remove_edge(list(integer()), map()) :: map()
  defp remove_edge(edge_nodes, graph) do
    edge_nodes
    |> Enum.reduce(Map.drop(graph, edge_nodes), fn edge_node, acc ->
      Enum.map(acc, fn {node, conns} -> {node, MapSet.delete(conns, edge_node)} end)
    end)
    |> Enum.into(%{})
  end

  @spec distance(map(), integer(), integer()) :: integer()
  defp distance(graph, p, q) do
    unchecked = graph |> Enum.map(&elem(&1, 0)) |> MapSet.new() |> MapSet.delete(p)

    Util.forever({0, MapSet.new([p]), unchecked}, fn _, {distance, next, unchecked} ->
      if Enum.member?(next, q) do
        {:halt, {distance, next, unchecked}}
      else
        next = Enum.flat_map(next, &graph[&1]) |> MapSet.new() |> MapSet.intersection(unchecked)
        unchecked = MapSet.difference(unchecked, next)
        {:cont, {distance + 1, next, unchecked}}
      end
    end)
    |> elem(0)
  end

  @spec circle(coord(), integer()) :: MapSet.t()
  defp circle({x, y}, distance) do
    0..distance
    |> Enum.flat_map(
      &[
        {x + &1, y + (distance - &1)},
        {x + &1, y - (distance - &1)},
        {x - &1, y + (distance - &1)},
        {x - &1, y - (distance - &1)}
      ]
    )
    |> MapSet.new()
  end

  @spec find_location(map(), integer(), list(coord())) :: {:ok, integer(), coord()} | :error
  defp find_location(graph, goal, nodes) do
    distances = Enum.map(nodes, fn {node, _} -> distance(graph, node, goal) end)

    locations =
      Enum.zip_with(nodes, distances, fn {_, coord}, distance -> circle(coord, distance) end)
      |> Enum.reduce(&MapSet.intersection/2)

    if MapSet.size(locations) == 1 do
      {:ok, goal, locations |> MapSet.to_list() |> Enum.at(0)}
    else
      :error
    end
  end

  @spec one(String.t()) :: integer()
  def one(input) do
    Util.forever(input |> create_graph(), fn _, acc ->
      edge_nodes =
        Enum.filter(acc, fn {_, conns} -> MapSet.size(conns) < 4 end) |> Enum.map(&elem(&1, 0))

      if length(edge_nodes) == 1 do
        {:halt, acc}
      else
        {:cont, remove_edge(edge_nodes, acc)}
      end
    end)
    |> Enum.at(0)
    |> elem(0)
  end

  @spec two(String.t(), integer(), coord(), coord(), coord()) :: list(integer())
  def two(input, goal \\ 2026, p1 \\ {47, 30}, p2 \\ {29, 59}, p3 \\ {56, 35}) do
    graph = input |> create_graph()
    known = %{1 => p1, 2 => p2, 3 => p3}

    Util.forever(known, fn _, known ->
      {:ok, node, location} =
        graph
        |> Stream.map(fn {node, _} -> find_location(graph, node, known) end)
        |> Stream.filter(fn
          {:ok, n, _} -> not Map.has_key?(known, n)
          _ -> false
        end)
        |> Enum.at(0)

      known = Map.put(known, node, location)

      case find_location(graph, goal, known) do
        {:ok, _, loc} -> {:halt, loc}
        _ -> {:cont, known}
      end
    end)
  end

  def main() do
    input = Util.input(6)
    IO.puts(one(input))
    IO.inspect(two(input))
  end
end
