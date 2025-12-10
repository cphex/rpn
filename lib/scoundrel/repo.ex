defmodule Scoundrel.Repo do
  use Ecto.Repo,
    otp_app: :scoundrel,
    adapter: Ecto.Adapters.SQLite3
end
