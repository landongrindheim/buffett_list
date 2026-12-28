class StatusController < ApplicationController
  def show
    @commit = ENV.fetch("RENDER_GIT_COMMIT", "unknown")
    @database_status = database_reachable? ? "reachable" : "unreachable"
  end

  private

  def database_reachable?
    ActiveRecord::Base.with_connection { |connection| connection.select_value("SELECT 1") }
    true
  rescue ActiveRecord::ActiveRecordError => error
    logger.error "Database unreachable: #{error.class}: #{error.message}"
    false
  end
end
