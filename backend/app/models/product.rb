class Product < ApplicationRecord
  belongs_to :category
  has_many :order_items, dependent: :destroy
  has_many :orders, through: :order_items

  validates :name, presence: true
  validates :description, presence: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :stock, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :category_id, presence: true

  def available?
    stock > 0
  end

  def reduce_stock(quantity)
    if stock >= quantity
      update(stock: stock - quantity)
      true
    else
      false
    end
  end
end
