defmodule ListLen do
  @moduledoc """
  Documentation for `ListLen`.
  """

  @doc """
  Calculates the length of a list
  """
  def list_len(list), do: list_len(list, 0)

  def list_len([], acc), do: acc

  def list_len([_head | tail], acc) do
    acc = acc + 1
    list_len(tail, acc)
  end
end
