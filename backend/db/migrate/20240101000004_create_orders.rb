# Migration for creating orders table
class CreateOrders < ActiveRecord::Migration[7.0]
  def change
    create_table :orders do |t|
      t.references :user, foreign_key: true, null: false
      t.decimal :total_price, precision: 10, scale: 2, null: false
      t.integer :status, default: 0
      t.timestamps
    end

    add_index :orders, :user_id, if_not_exists: true
    add_index :orders, :status, if_not_exists: true
  end
end
