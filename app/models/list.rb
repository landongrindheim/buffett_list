class List < ApplicationRecord
  belongs_to :account
  has_many :commitments, -> { order(:id) }
end
