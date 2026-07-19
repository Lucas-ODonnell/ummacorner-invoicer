require "test_helper"

class CustomerTest < ActiveSupport::TestCase
  test "valid customer" do
    customer = Customer.new(name: "John Doe", phone: "555-555-5555")
    assert customer.valid?
  end

  test "invalid without name" do
    customer = Customer.new(phone: "555-555-5555")
    assert_not customer.valid?
  end

  test "invalid without phone" do
    customer = Customer.new(name: "John Doe")
    assert_not customer.valid?
  end

  test "invalid with duplicate phone" do
    Customer.create!(name: "John Doe", phone: "555-555-5555")
    duplicate = Customer.new(name: "Jane Doe", phone: "555-555-5555")
    assert_not duplicate.valid?
  end
end
