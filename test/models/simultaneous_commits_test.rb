require "test_helper"

class SimultaneousCommitsTest < ActiveSupport::TestCase
  self.use_transactional_tests = false

  teardown do
    [ Commitment, List, Account ].each(&:delete_all)
  end

  test "a commit that waited for another one is refused" do
    list = Account.create!.list
    late_commit = nil

    list.with_lock do
      late_commit = Thread.new { List.find(list.id).commit_to([ "learn Go" ]) }
      wait_until_blocked_by_this_transaction
      list.commitments.create!(wording: "write book")
    end

    assert_equal false, late_commit.value
    assert_equal [ "write book" ], list.reload.commitments.map(&:wording)
  end

  private
    def wait_until_blocked_by_this_transaction
      Timeout.timeout(5) { sleep 0.01 until blocking_another_transaction? }
    end

    def blocking_another_transaction?
      ActiveRecord::Base.uncached do
        ActiveRecord::Base.connection.select_value(<<~SQL)
          SELECT EXISTS (
            SELECT FROM pg_locks
            WHERE NOT granted AND pg_backend_pid() = ANY (pg_blocking_pids(pid))
          )
        SQL
      end
    end
end
