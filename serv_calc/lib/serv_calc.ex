defmodule ServCalc do
  @moduledoc """
  Stateful server calculator.
  """

  def start(init_val \\ 0) do
    spawn(fn -> loop(init_val) end)
  end

  def loop(cur_val) do
    cur_val =
      receive do
        {:add, val} ->
          cur_val + val

        {:sub, val} ->
          cur_val - val

        {:mult, val} ->
          cur_val * val

        {:div, val} ->
          div(cur_val, val)

        {:value, caller} ->
          send(caller, {:response, cur_val})
          cur_val

        _ ->
          IO.puts("VERY BAD REQUEST!!!!")
          cur_val
      end

    loop(cur_val)
  end

  def add(pid, val), do: send(pid, {:add, val})
  def sub(pid, val), do: send(pid, {:sub, val})
  def mult(pid, val), do: send(pid, {:mult, val})
  def divide(pid, val), do: send(pid, {:div, val})

  def value(pid) do
    send(pid, {:value, self()})

    receive do
      {:response, val} -> val
    end
  end
end
