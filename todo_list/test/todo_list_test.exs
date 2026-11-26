defmodule TodoListTest do
  use ExUnit.Case

  import ExUnit.CaptureIO

  test "Create a new TodoList" do
    assert TodoList.new() == %TodoList{next_id: 0, entries: %{}}
  end

  test "TodoList.entries/2 returns entries" do
    tl = TodoList.new()
    assert TodoList.entries(tl, Date.utc_today()) == []
  end

  test "TodoList.add_entry/2 adds entries correctly" do
    tl = TodoList.new()
    date = ~D[2026-11-25]
    entry = %{date: date, title: "Read Elixir In Action"}

    tl = TodoList.add_entry(tl, entry)

    assert [%{date: ^date, title: "Read Elixir In Action"}] =
             TodoList.entries(tl, date)
  end

  test "to_string implemented for TodoList" do
    assert capture_io(fn -> IO.puts(TodoList.new()) end) == "#TodoList\n"
  end
end
