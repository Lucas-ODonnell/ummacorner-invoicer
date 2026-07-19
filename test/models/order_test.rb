require "test_helper"

class OrderTest < ActiveSupport::TestCase
  setup do
    @customer = Customer.create!(name: "John Doe", phone: "555-555-5555")
  end

  test "valid order" do
    order = Order.new(customer: @customer, placed_at: Time.current)
    assert order.valid?
  end

  test "invalid without customer" do
    order = Order.new(placed_at: Time.current)
    assert_not order.valid?
  end

  test "default status is pending" do
    order = Order.create!(customer: @customer, placed_at: Time.current)
    assert order.pending?
  end


  test "status transitions" do
    order = Order.create!(customer: @customer, placed_at: Time.current)
    order.confirmed!
    assert order.confirmed?
  end

  test "generates invoice number on create" do
    order = Order.create!(customer: @customer, placed_at: Time.current)
    assert_not_nil order.invoice_number
    assert_match /INV-\d{4}-\d{4}/, order.invoice_number
  end

  test "invoice numbers are sequential" do
    order1 = Order.create!(customer: @customer, placed_at: Time.current)
    order2 = Order.create!(customer: @customer, placed_at: Time.current)
    num1 = order1.invoice_number.split('-').last.to_i
    num2 = order2.invoice_number.split('-').last.to_i
    assert_equal 1, num2 - num1
  end

end
