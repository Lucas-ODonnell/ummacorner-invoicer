class Order < ApplicationRecord
  belongs_to :customer
  has_many :order_items, dependent: :destroy
  has_many :menu_items, through: :order_items

  accepts_nested_attributes_for :order_items, allow_destroy: true, reject_if: :all_blank
  enum status: { pending: 0, confirmed: 1, ready: 2, completed: 3, cancelled: 4 }

  scope :completed, -> { where(status: :completed) }

  validates :placed_at, presence: true
  validates :status, presence: true
  validates :invoice_number, uniqueness: true, allow_nil: true

  before_create :generate_invoice_number

  def total
    order_items.sum { |item| item.price_at_time * item.quantity }
  end

  def item_count
    order_items.sum(:quantity)
  end

  def to_s
    "Order ##{id} - #{customer.name} - #{placed_at.strftime('%B %d, %Y %I:%M %p')}"
  end

  private
  def generate_invoice_number
    year = Time.current.year
    last_order = Order.where("invoice_number LIKE ?", "INV-#{year}-%")
                      .order(:invoice_number)
                      .last
    last_number = last_order ? last_order.invoice_number.split('-').last.to_i : 0
    self.invoice_number = "INV-#{year}-#{format('%04d', last_number + 1)}"
  end


end
