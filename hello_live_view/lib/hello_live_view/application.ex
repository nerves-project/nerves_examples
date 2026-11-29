defmodule HelloLiveView.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children =
      [
        # Start the Telemetry supervisor
        HelloLiveViewWeb.Telemetry,
        # Start the PubSub system
        {Phoenix.PubSub, name: HelloLiveView.PubSub},
        # Start the Endpoint (http/https)
        HelloLiveViewWeb.Endpoint
        # Start a worker by calling: HelloLiveView.Worker.start_link(arg)
        # {HelloLiveView.Worker, arg}
      ] ++ target_children()

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: HelloLiveView.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # List all child processes to be supervised
  if Mix.target() == :host do
    defp target_children() do
      [
        # Children that only run on the host
        # Starts a worker by calling: HelloLiveView.Worker.start_link(arg)
        # {HelloLiveView.Worker, arg},
      ]
    end
  else
    defp target_children() do
      [
        # Children for all targets except host
        # Starts a worker by calling: HelloLiveView.Worker.start_link(arg)
        # {HelloLiveView.Worker, arg},
      ]
    end
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    HelloLiveViewWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
