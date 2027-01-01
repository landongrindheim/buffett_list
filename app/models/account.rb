class Account < ApplicationRecord
  has_one :list

  before_create :build_list
end
