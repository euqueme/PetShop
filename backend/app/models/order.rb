class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items

  accepts_nested_attributes_for :order_items

  validates :user_id, presence: true
  validates :total_price, presence: true

  enum status: { pending: 0, processing: 1, completed: 2, cancelled: 3 }

  before_save :calculate_and_set_total

  scope :recent, -> { order(created_at: :desc) }

  def calculate_total
    order_items.sum { |item| item.price * item.quantity }
  end

  private

  def calculate_and_set_total
    self.total_price = calculate_total if order_items.present?
  end
end
