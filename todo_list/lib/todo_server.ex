defmodule TodoServer do
  def start do
    tl = TodoList.new()
    spawn(fn -> loop(tl) end)
  end

  def loop(cur_tl) do
    new_tl =
      receive do
        pattern -> process_message(cur_tl, pattern)
      end

    loop(new_tl)
  end

  def process_message(tl, {:add_entry, entry}), do: TodoList.add_entry(tl, entry)

  def process_message(tl, {caller, :entries, date}) do
    send(
      caller,
      {:response, TodoList.entries(tl, date)}
    )

    tl
  end

  def process_message(tl, unhandled_msg) do
    IO.puts("Very very bad request: #{unhandled_msg}")
    tl
  end

  def add_entry(server_pid, entry) do
    send(server_pid, {:add_entry, entry})
  end

  def entries(server_pid, date) do
    send(
      server_pid,
      {self(), :entries, date}
    )

    receive do
      {:response, entries} -> entries
    end
  end
end
