defmodule UiWeb.PageLive do
  use UiWeb, :live_view

  @refresh_interval_ms 1000

  @impl Phoenix.LiveView
  def mount(_params, _session, socket) do
    if connected?(socket), do: schedule_refresh()

    {:ok,
     assign(socket,
       uptime_seconds: uptime_seconds(),
       serial_number: serial_number()
     )}
  end

  @impl Phoenix.LiveView
  def handle_info(:tick, socket) do
    schedule_refresh()
    {:noreply, assign(socket, uptime_seconds: uptime_seconds())}
  end

  @impl Phoenix.LiveView
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <h1 class="text-2xl font-semibold">Hello from a Nerves poncho project!</h1>
      <p>Phoenix v{Application.spec(:phoenix, :vsn)}</p>
      <p>Serial number: {@serial_number}</p>
      <p>Uptime: {@uptime_seconds} s</p>
    </Layouts.app>
    """
  end

  defp schedule_refresh(), do: Process.send_after(self(), :tick, @refresh_interval_ms)

  defp uptime_seconds() do
    {ms, _} = :erlang.statistics(:wall_clock)
    div(ms, 1000)
  end

  defp serial_number(), do: Nerves.Runtime.serial_number()
end
