require "test_helper"

class AccountTest < ActiveSupport::TestCase
  test "a list takes no new commitments" do
    example = YAML.load_file(Rails.root.join("examples/list_takes_no_new_commitments.yml"))
    new_idea = example["action"][/\Acommit to "(.+)"\z/, 1]
    account = Account.create!
    account.commit_to(example["commitments"])

    assert_equal false, account.commit_to([ new_idea ])
    assert_equal example["expect"]["commitments"], commitments_of(account)
  end

  test "an account without a list can commit to ideas" do
    account = Account.create!

    assert_equal true, account.commit_to([ "write book", "learn Go" ])
    assert_equal [ "write book", "learn Go" ], commitments_of(account)
  end

  test "the database refuses a second list for an account" do
    account = Account.create!
    List.create!(account: account)

    assert_raises(ActiveRecord::RecordNotUnique) { List.create!(account: account) }
  end

  private
    def commitments_of(account)
      account.reload.list.commitments.map(&:wording)
    end
end
