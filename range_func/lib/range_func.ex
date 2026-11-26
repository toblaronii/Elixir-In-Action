defmodule RangeFunc do
  @moduledoc """
  Documentation for `RangeFunc`.
  """

  def range(from, to) when is_integer(from) and is_integer(to) and from <= to,
    do: range(from, to, [])

  defp range(curr, to, acc) when curr > to do
    Enum.reverse(acc)
  end

  defp range(curr, to, acc) do
    acc = [curr | acc]
    curr = curr + 1
    range(curr, to, acc)
  end
end
