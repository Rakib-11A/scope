class CreateLevels < ActiveRecord::Migration[8.0]
  def change
    create_table :levels do |t|
      t.string :name
      t.integer :required_level
      t.string :difficulty
      t.references :game, null: false, foreign_key: true

      t.timestamps
    end
  end
end
