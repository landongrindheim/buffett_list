class List < ApplicationRecord
  belongs_to :account
  has_many :ideas, -> { order(:id) }
  has_many :commitments, -> { order(:id) }

  def capture(wording)
    ideas.create!(wording: wording)
  end

  def commit_to(ideas)
    with_lock do
      next false if commitments.any?

      commitments.create!(ideas.map { |idea| { wording: idea } })
      true
    end
  end
end
