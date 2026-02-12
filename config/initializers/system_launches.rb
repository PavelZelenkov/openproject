require "socket"

Rails.application.config.after_initialize do
  next unless defined?(Rails::Server)

  table_exists = ActiveRecord::Base.connection_pool.with_connection do |c|
    c.data_source_exists?("system_launches")
  end

  next unless table_exists

  SystemLaunch.create!(
    started_at: Time.current,
    hostname: Socket.gethostname,
    pid: Process.pid,
    rails_env: Rails.env,
    ruby_version: RUBY_VERSION
  )
end
