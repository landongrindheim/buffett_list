require "test_helper"

class CaptureIdeasTest < ActionDispatch::IntegrationTest
  test "the home page has a box to add an idea" do
    get "/"

    assert_select "form[action='/ideas'][method=post]" do
      assert_select "input[type=text][name=wording]"
      assert_select "[type=submit]"
    end
  end

  test "shows captured ideas, oldest first" do
    capture "write book"
    capture "learn Go"

    assert_equal [ "write book", "learn Go" ], ideas_seen_by(self)
  end

  test "shows an older idea first even when the database stored it later" do
    capture "learn Go"
    newer_idea = Idea.last
    newer_idea.list.ideas.create!(id: newer_idea.id - 1, wording: "write book")

    assert_equal [ "write book", "learn Go" ], ideas_seen_by(self)
  end

  test "each browser sees only its own ideas" do
    alice = open_session
    bob = open_session
    alice.post "/ideas", params: { wording: "write book" }
    bob.post "/ideas", params: { wording: "learn Go" }

    assert_equal [ "write book" ], ideas_seen_by(alice)
    assert_equal [ "learn Go" ], ideas_seen_by(bob)
    assert_empty ideas_seen_by(open_session)
  end

  test "ideas are still there after the browser closes" do
    capture "write book"

    account_cookie = cookies.get_cookie("account_id")

    assert_operator account_cookie.expires, :>, 1.year.from_now
  end

  test "a browser cannot choose its account" do
    capture "write book"
    intruder = open_session
    intruder.cookies["account_id"] = Account.last.id.to_s

    assert_empty ideas_seen_by(intruder)
  end

  test "refuses a blank idea with a message" do
    capture "write book"
    capture "  "
    follow_redirect!

    assert_select "[role=alert]", "Write down your idea first."
    assert_equal [ "write book" ], ideas_seen_by(self)
  end

  test "only capturing an idea creates an account" do
    assert_no_difference "Account.count" do
      get "/"
      capture ""
    end

    assert_difference("Account.count", 1) { capture "write book" }
    assert_no_difference("Account.count") { capture "learn Go" }
  end

  test "keeps the wording of ideas out of the log" do
    log = StringIO.new
    logger = ActiveSupport::Logger.new(log, level: :info)
    Rails.logger.broadcast_to(logger)

    capture "write book"

    assert_match(/Parameters: .*FILTERED/, log.string)
    assert_no_match(/write book/, log.string)
  ensure
    Rails.logger.stop_broadcasting_to(logger)
  end

  private
    def capture(wording)
      post "/ideas", params: { wording: wording }
      assert_redirected_to "/"
    end

    def ideas_seen_by(browser)
      browser.get "/"
      browser.css_select("#ideas li").map(&:text)
    end
end
