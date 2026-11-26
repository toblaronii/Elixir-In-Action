defmodule TodoList.CsvImporterTest do
  use ExUnit.Case

  test "import_csv/1" do
    TodoList.CsvImporter.import_csv!("static/todos.csv")
  end
end
