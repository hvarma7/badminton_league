class AddUniqueIndexToPlayerNames < ActiveRecord::Migration[8.0]
  def change
    add_index :players, :name
    add_index :players, :nickname, unique: true
  end
end
