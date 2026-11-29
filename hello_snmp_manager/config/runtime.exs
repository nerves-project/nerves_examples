import Config

if config_target() != :host do
  Application.ensure_all_started(:logger_backends)
  LoggerBackends.add(RingLogger)
end
