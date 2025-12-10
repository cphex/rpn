defmodule ScoundrelWeb.PageController do
  use ScoundrelWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
