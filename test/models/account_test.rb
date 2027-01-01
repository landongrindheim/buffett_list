require "test_helper"

class AccountTest < ActiveSupport::TestCase
  test "a new account has a list without commitments" do
    account = Account.create!.reload

    assert_empty account.list.commitments
  end

  test "the database refuses a second list for an account" do
    account = Account.create!

    assert_raises(ActiveRecord::RecordNotUnique) { List.create!(account: account) }
  end
end
