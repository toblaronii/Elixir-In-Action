defmodule StreamsTest do
  use ExUnit.Case
  doctest Streams

  test "Line Lengths" do
    Streams.lines_lengths!("lib/streams.ex")
    |> IO.inspect()
  end

  test "words per line" do
    Streams.words_per_line!("lib/streams.ex")
    |> IO.inspect()
  end
end
