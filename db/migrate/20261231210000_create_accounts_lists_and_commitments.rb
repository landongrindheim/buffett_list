class CreateAccountsListsAndCommitments < ActiveRecord::Migration[8.1]
  def change
    create_table :accounts do |t|
      t.timestamps
    end

    create_table :lists do |t|
      t.references :account, null: false, foreign_key: true, index: { unique: true }
      t.timestamps
    end

    create_table :commitments do |t|
      t.references :list, null: false, foreign_key: true
      t.string :wording, null: false
      t.timestamps
    end
  end
end
