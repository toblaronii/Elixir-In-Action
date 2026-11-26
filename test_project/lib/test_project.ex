defmodule TestProject do
  @moduledoc """
  Documentation for `TestProject`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> TestProject.hello()
      :world

  """
  defp http_client, do: Application.get_env(:test_project, :http_client, HTTPoison)

  def hello do
    :world
  end

  def send_msg(pid) do
    send(pid, :ping)
  end

  def arb_get!(url) do
    http_client().get!(url)
  end
end
