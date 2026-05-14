# Migration for creating products table
class CreateProducts < ActiveRecord::Migration[7.0]
  def change
    create_table :products do |t|
      t.string :name, null: false, limit: 255
      t.text :description
      t.decimal :price, precision: 10, scale: 2, null: false
      t.integer :stock, default: 0, null: false
      t.references :category, foreign_key: true, null: false
      t.timestamps
    end

    add_index :products, :name
  end
end
