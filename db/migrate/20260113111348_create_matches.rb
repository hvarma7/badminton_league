class CreateMatches < ActiveRecord::Migration[8.0]
  def change
    create_table :matches do |t|
      t.references :winner, null: false# , foreign_key: true
      t.references :loser, null: false# , foreign_key: true

      t.timestamps
    end
  end
end
