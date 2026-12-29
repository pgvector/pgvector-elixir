if Code.ensure_loaded?(Ecto) do
  defmodule Pgvector.Ecto.Vector do
    use Ecto.Type

    @type t :: Pgvector.t()

    def type, do: :vector

    def cast(value) do
      {:ok, value |> Pgvector.new()}
    rescue
      _ in [ArgumentError, FunctionClauseError] -> :error
    end

    def load(data) do
      {:ok, data}
    end

    def dump(value) do
      {:ok, value}
    end
  end
end
