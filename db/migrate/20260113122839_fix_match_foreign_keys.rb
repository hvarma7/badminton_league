class FixMatchForeignKeys < ActiveRecord::Migration[8.0]
  def change
    # remove_foreign_key :matches, :losers rescue nil
    # remove_foreign_key :matches, :winners rescue nil

    add_foreign_key :matches, :players, column: :winner_id
    add_foreign_key :matches, :players, column: :loser_id
  end
end
