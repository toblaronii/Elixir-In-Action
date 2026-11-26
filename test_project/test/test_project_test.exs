defmodule TestProjectTest do
  use ExUnit.Case, async: true
  doctest TestProject

  import Mox
  setup :verify_on_exit!

  test "greets the world" do
    assert TestProject.hello() == :world
  end

  test "recieves message" do
    TestProject.send_msg(self())
    assert_receive :ping
  end

  test ":ok on 200" do
    expect(HTTPoison.BaseMock, :get, fn _ -> {:ok, "What a guy!"} end)

    assert {:ok, _} = TestProject.arb_get!("https://elixirschool.com/en/lessons/testing/mox")
  end
end
