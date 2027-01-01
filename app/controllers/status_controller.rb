class StatusController < ApplicationController
  def show
    @commit = ENV.fetch("RENDER_GIT_COMMIT", "unknown")
    database_reachable = database_reachable?
    @database_status = database_reachable ? "reachable" : "unreachable"
    @latest_migration = database_reachable ? latest_migration : "unknown"
  end

  private

  def database_reachable?
    ActiveRecord::Base.with_connection { |connection| connection.select_value("SELECT 1") }
    true
  rescue ActiveRecord::ActiveRecordError => error
    logger.error "Database unreachable: #{error.class}: #{error.message}"
    false
  end

  def latest_migration
    ActiveRecord::Base.connection_pool.migration_context.current_version
  end
end
