class CreateCharacters < ActiveRecord::Migration[8.0]
  def change
    create_table :characters do |t|
      t.string :name
      t.text :description
      t.integer :strength
      t.integer :coordination
      t.integer :health
      t.integer :beauty
      t.integer :intellect
      t.integer :reason
      t.integer :creativity
      t.integer :influence

      t.timestamps
    end
  end
end
