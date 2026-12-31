class Account < ApplicationRecord
  has_one :list

  def commit_to(ideas)
    with_lock do
      next false if list

      create_list!(commitments: ideas.map { |idea| Commitment.new(wording: idea) })
      true
    end
  end
end
