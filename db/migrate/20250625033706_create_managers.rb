class CreateManagers < ActiveRecord::Migration[8.0]
  def change
    create_table :managers do |t|
      t.string :name
      t.string :status
      t.integer :experience_years
      t.integer :salary
      t.references :company, null: false, foreign_key: true

      t.timestamps
    end
  end
end
