ExUnit.start()

Mox.defmock(HTTPoison.BaseMock, for: HTTPoison.Base)

Application.put_env(:test_project, :http_client, HTTPoison.BaseMock)
