class CreateIdeas < ActiveRecord::Migration[8.1]
  def change
    create_table :ideas do |t|
      t.references :list, null: false, foreign_key: true
      t.string :wording, null: false
      t.timestamps
    end
  end
end
