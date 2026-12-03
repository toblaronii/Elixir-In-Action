defmodule ProcessesTest do
  @moduledoc """
  Documentation for `ProcessesTest`.
  """

  @doc """
  Simulate a long database query
  """

  def query(query_def) do
    Process.sleep(2000)
    "QUERY: #{query_def}"
  end

  def async_query(query_def) do
    caller = self()

    spawn(fn ->
      query_result = query(query_def)
      send(caller, {:query_result, query_result})
    end)
  end
end
