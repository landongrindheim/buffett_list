require "test_helper"

class StatusPageTest < ActionDispatch::IntegrationTest
  setup { @original_commit = ENV["RENDER_GIT_COMMIT"] }
  teardown { ENV["RENDER_GIT_COMMIT"] = @original_commit }

  test "shows the commit Render deployed" do
    ENV["RENDER_GIT_COMMIT"] = "0123abc"

    get "/status"

    assert_select "#commit", "0123abc"
  end

  test "says the commit is unknown outside Render" do
    ENV.delete("RENDER_GIT_COMMIT")

    get "/status"

    assert_select "#commit", "unknown"
  end

  test "shows the latest migration the database has run" do
    ActiveRecord::Base.connection_pool.schema_migration.create_version("29990101000000")

    get "/status"

    assert_select "#latest_migration", "29990101000000"
  end
end

class StatusPageWithIdleDatabaseTest < ActionDispatch::IntegrationTest
  self.use_transactional_tests = false

  setup { ActiveRecord::Base.connection_pool.disconnect! }

  test "connects and says the database is reachable" do
    get "/status"

    assert_select "#database", "reachable"
  end
end

class StatusPageWithoutDatabaseTest < ActionDispatch::IntegrationTest
  self.use_transactional_tests = false

  setup do
    @working_config = ActiveRecord::Base.connection_db_config
    ActiveRecord::Base.establish_connection(@working_config.configuration_hash.merge(port: 1))
  end

  teardown { ActiveRecord::Base.establish_connection(@working_config) }

  test "still loads and says the database is unreachable" do
    get "/status"

    assert_response :success
    assert_select "#database", "unreachable"
    assert_select "#latest_migration", "unknown"
  end

  test "logs why the database is unreachable" do
    log = StringIO.new
    logger = ActiveSupport::Logger.new(log, level: :info)
    Rails.logger.broadcast_to(logger)

    get "/status"

    assert_match(/Database unreachable: ActiveRecord::\w+.*port 1/m, log.string)
  ensure
    Rails.logger.stop_broadcasting_to(logger)
  end
end
