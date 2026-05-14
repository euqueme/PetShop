class User < ApplicationRecord
  has_many :orders, dependent: :destroy
  has_many :order_items, through: :orders

  validates :email, presence: true, uniqueness: true
  validates :password_digest, presence: true
  validates :name, presence: true

  has_secure_password

  enum role: { customer: 0, admin: 1 }
end
