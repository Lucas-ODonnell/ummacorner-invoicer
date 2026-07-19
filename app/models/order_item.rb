class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :menu_item

  validates :quantity, presence: true, numericality: { greater_than: 0, only_integer: true }
  validates :price_at_time, presence: true, numericality: { greater_than: 0 }
end
