defmodule RangeFuncTest do
  use ExUnit.Case
  doctest RangeFunc

  test "Same number gives empty list" do
    assert RangeFunc.range(0, 0) == [0]
  end

  test "1 less gives only the lower val" do
    assert RangeFunc.range(0, 1) == [0, 1]
  end

  test "Test it works" do
    assert RangeFunc.range(0, 3) == [0, 1, 2, 3]
  end
end
