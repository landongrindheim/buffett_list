require "test_helper"

class ListTest < ActiveSupport::TestCase
  test "a list takes no new commitments" do
    example = YAML.load_file(Rails.root.join("examples/list_takes_no_new_commitments.yml"))
    new_idea = example["action"][/\Acommit to "(.+)"\z/, 1]
    list = Account.create!.list
    list.commit_to(example["commitments"])

    assert_equal false, list.commit_to([ new_idea ])
    assert_equal example["expect"]["commitments"], commitments_on(list)
  end

  test "a list without commitments can commit to ideas" do
    list = Account.create!.list

    assert_equal true, list.commit_to([ "write book", "learn Go" ])
    assert_equal [ "write book", "learn Go" ], commitments_on(list)
  end

  test "a list with one commitment takes no more" do
    list = Account.create!.list
    list.commit_to([ "write book" ])

    assert_equal false, list.commit_to([ "learn Go" ])
    assert_equal [ "write book" ], commitments_on(list)
  end

  test "one account's commitments do not close another account's list" do
    Account.create!.list.commit_to([ "write book" ])
    list = Account.create!.list

    assert_equal true, list.commit_to([ "learn Go" ])
    assert_equal [ "learn Go" ], commitments_on(list)
  end

  private
    def commitments_on(list)
      list.reload.commitments.map(&:wording)
    end
end
