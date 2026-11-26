defmodule ListLenTest do
  use ExUnit.Case
  doctest ListLen
  import ListLen

  test "Length of empty list is zero" do
    assert list_len([]) == 0
  end

  test "Length == 3" do
    assert list_len([3, 1, 3]) == 3
  end

  test "Length == 10" do
    assert list_len([3, 1, 3, "hell", :heloo, 5000, 3.0, 10, 20, 40]) == 10
  end
end
