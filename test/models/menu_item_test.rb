require "test_helper"

class MenuItemTest < ActiveSupport::TestCase
  test "valid menu item" do
    item = MenuItem.new(name: "Burger", price: 9.99)
    assert item.valid?
  end

  test "invalid without name" do
    item = MenuItem.new(price: 9.99)
    assert_not item.valid?
  end

  test "invalid without price" do
    item = MenuItem.new(name: "Burger")
    assert_not item.valid?
  end

  test "invalid with negative price" do
    item = MenuItem.new(name: "Burger", price: -1.00)
    assert_not item.valid?
  end
end
