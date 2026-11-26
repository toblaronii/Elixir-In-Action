defmodule Streams do
  @moduledoc """
  Documentation for `Streams`.
  """

  def lines_lengths!(file_path) do
    File.stream!(file_path)
    |> Stream.map(&String.replace(&1, "\n", ""))
    |> Enum.map(&String.length/1)
  end

  def words_per_line!(file_path) do
    File.stream!(file_path)
    |> Stream.map(&String.replace(&1, "\n", ""))
    |> Enum.map(fn line -> length(String.split(line)) end)
  end
end
