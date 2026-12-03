defmodule DatabaseServer do
  def start do
    spawn(&loop/0)
  end

  def loop do
    receive do
      ...
    end

    loop()
  end
end
