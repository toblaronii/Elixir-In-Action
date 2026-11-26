defmodule TodoList.CsvImporter do
  def import_csv!(file_path) do
    File.stream!(file_path)
    |> Stream.map(&String.trim_trailing/1)
    |> Stream.map(&String.split(&1, ","))
    |> Enum.map(fn [date, title] ->
      %{date: Date.from_iso8601!(date), title: title}
    end)
    |> TodoList.new()
  end
end
