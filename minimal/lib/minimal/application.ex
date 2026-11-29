defmodule Minimal.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  def start(_type, _args) do
    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Minimal.Supervisor]

    children =
      [
        # Children for all targets
        # Starts a worker by calling: Minimal.Worker.start_link(arg)
        # {Minimal.Worker, arg},
      ] ++ target_children()

    Supervisor.start_link(children, opts)
  end

  # List all child processes to be supervised
  if Mix.target() == :host do
    defp target_children() do
      [
        # Children that only run on the host
        # Starts a worker by calling: Minimal.Worker.start_link(arg)
        # {Minimal.Worker, arg},
      ]
    end
  else
    defp target_children() do
      [
        # Children for all targets except host
        # Starts a worker by calling: Minimal.Worker.start_link(arg)
        # {Minimal.Worker, arg},
      ]
    end
  end
end
