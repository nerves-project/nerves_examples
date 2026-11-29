defmodule HelloSnmpAgent.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: HelloSnmpAgent.Supervisor]

    children =
      [
        {HelloSnmpAgent.Agent, %{}}
        # Children for all targets
        # Starts a worker by calling: HelloSnmpAgent.Worker.start_link(arg)
        # {HelloSnmpAgent.Worker, arg},
      ] ++ target_children()

    Supervisor.start_link(children, opts)
  end

  # List all child processes to be supervised
  if Mix.target() == :host do
    defp target_children() do
      [
        # Children that only run on the host
        # Starts a worker by calling: HelloSnmpAgent.Worker.start_link(arg)
        # {HelloSnmpAgent.Worker, arg},
      ]
    end
  else
    defp target_children() do
      [
        # Children for all targets except host
        # Starts a worker by calling: HelloSnmpAgent.Worker.start_link(arg)
        # {HelloSnmpAgent.Worker, arg},
      ]
    end
  end
end
