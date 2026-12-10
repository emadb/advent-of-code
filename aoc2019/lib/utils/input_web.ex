defmodule InputWeb do
  use Tesla
  plug Tesla.Middleware.Headers, [
    {"user-agent", "Tesla"},
    {"cookie", "session=" <> Keyword.get(config(), :session_cookie)}
  ]

  def get_input(day, year) do
    cond do
      in_cache?(day, year) ->
        from_cache!(day, year)

      allow_network?() ->
        download!(day, year)

      true ->
        raise "Cache miss for day #{day} of year #{year} and `:allow_network?` is not `true`"
    end
  end

  def delete_input(day, year), do: File.rm!(cache_path(day, year))

  defp cache_path(day, _) do
    day = to_string(day)
    Path.join(cache_dir(), "/day_#{String.pad_leading(day, 2, "0")}.txt")
  end
  defp in_cache?(day, year), do: File.exists?(cache_path(day, year))

  defp store_in_cache!(day, year, input) do
    path = cache_path(day, year)
    :ok = path |> Path.dirname() |> File.mkdir_p()

    IO.inspect path, label: ">>>>>"

    :ok = File.write(path, input)
  end

  defp from_cache!(day, year), do: File.read!(cache_path(day, year))

  defp download!(day, year) do

    {:ok,  %Tesla.Env{body: body}} = get("https://adventofcode.com/#{year}/day/#{day}/input")

    IO.inspect "STORING"
    store_in_cache!(day, year, body)
    IO.inspect "STORING DON"
    body
  end

  defp cache_dir do
    config()
    |> Keyword.get(
      :cache_dir,
     "./lib/input"
    )
    |> Path.expand()
  end

  defp config, do: Application.get_env(:aoc, __MODULE__)
  defp allow_network?, do: Keyword.get(config(), :allow_network?, false)

end
