defmodule HelloSqlite.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  def start(_type, _args) do
    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: HelloSqlite.Supervisor]

    children =
      [
        # Children for all targets
        HelloSqlite.Repo,
        {Task, &HelloSqlite.MigrationHelpers.migrate/0},
        HelloSqlite.SchedulerUsagePoller
      ] ++ target_children()

    Supervisor.start_link(children, opts)
  end

  # List all child processes to be supervised
  if Mix.target() == :host do
    defp target_children() do
      [
        # Children that only run on the host
      ]
    end
  else
    defp target_children() do
      [
        # Children for all targets except host
      ]
    end
  end
end
