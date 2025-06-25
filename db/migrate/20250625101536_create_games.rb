class CreateGames < ActiveRecord::Migration[8.0]
  def change
    create_table :games do |t|
      t.string :name
      t.integer :current_level
      t.string :difficulty

      t.timestamps
    end
  end
end
