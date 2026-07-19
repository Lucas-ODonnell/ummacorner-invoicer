require "test_helper"

class OrderItemTest < ActiveSupport::TestCase
  setup do
    @customer = Customer.create!(name: "John Doe", phone: "555-555-5555")
    @order = Order.create!(customer: @customer, placed_at: Time.current)
    @menu_item = MenuItem.create!(name: "Burger", price: 9.99)
  end

  test "valid order item" do
    item = OrderItem.new(order: @order, menu_item: @menu_item, price_at_time: @menu_item.price)
    assert item.valid?
  end

  test "invalid without order" do
    item = OrderItem.new(menu_item: @menu_item, price_at_time: 9.99)
    assert_not item.valid?
  end

  test "invalid without menu item" do
    item = OrderItem.new(order: @order, price_at_time: 9.99)
    assert_not item.valid?
  end

  test "default quantity is 1" do
    item = OrderItem.create!(order: @order, menu_item: @menu_item, price_at_time: @menu_item.price)
    assert_equal 1, item.quantity
  end

  test "captures price at time of order" do
    item = OrderItem.create!(order: @order, menu_item: @menu_item, price_at_time: @menu_item.price)
    @menu_item.update!(price: 15.00)
    assert_equal 9.99, item.price_at_time
  end
end
