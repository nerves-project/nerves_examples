defmodule UiWeb.PageLiveTest do
  use UiWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  test "shows the serial number and uptime", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/")

    assert html =~ "Serial number:"
    assert html =~ "Uptime:"
  end
end
