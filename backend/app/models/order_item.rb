class OrderItem < ApplicationRecord
  belongs_to :order, optional: true
  belongs_to :product

  validates :product_id, presence: true
  validates :order_id, presence: true, on: :update
  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :price, presence: true, numericality: { greater_than: 0 }

  def subtotal
    price * quantity
  end
end
