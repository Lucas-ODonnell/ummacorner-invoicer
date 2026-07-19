class Customer < ApplicationRecord
  has_many :order

  validates :name, presence: true
  validates :phone, presence: true, uniqueness: true

  def active_order
    orders.where(status: [:pending, :confirmed, :ready]).last
  end

  def order_history
    orders.where(status: :completed).order(placed_at: :desc)
  end

  def total_spent
    orders.completed.joins(:order_items).sum('order_items.price_at_time * order_items.quantity')
  end
end
