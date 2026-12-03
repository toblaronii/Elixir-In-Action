defmodule ProcessesTestTest do
  use ExUnit.Case
  doctest ProcessesTest

  import ProcessesTest

  test "Run 5 Queries async" do
    Enum.each(1..5, fn n -> async_query("Query #{n}") end)
  end
end
