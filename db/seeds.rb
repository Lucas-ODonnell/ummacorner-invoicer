menu_items = [
  { name: "Soonduboo + Galbi", description: "Tofu soup + 6 pieces of galbi", price: 25 },
  { name: "Soonduboo + Pork", description: "Thinly sliced spicy marinated pork", price: 19 },
  { name: "Soonduboo + Bulgogi", description: "Thinly sliced sirloin beef", price: 19 },
  { name: "Soonduboo", description: "Tofu soup with assorted seafoods", price: 12 },
  { name: "Galbi", description: "Short beef ribs (9 piece)", price: 19 },
  { name: "Pork Bulgogi", description: "Thinly sliced marinated pork", price: 14 },
  { name: "Beef Bulgogi", description: "Thinly sliced marinated beef", price: 14 },
  { name: "Fried Chicken", description: "Original, hot, or soy (dipping only)", price: 14 },
  { name: "Kimchi Fried Rice", description: "Served with sunny side egg", price: 14 },
  { name: "Tteokbokki", description: nil, price: 10 },
  { name: "Rose Tteokbokki", description: nil, price: 14 },
  { name: "Mandu (12 pieces)", description: nil, price: 8 },
  { name: "Gimbap", description: nil, price: 6 },
  { name: "Mandu (8 pieces)", description: nil, price: 5 },
  { name: "French Fries", description: nil, price: 5 },
  { name: "Rice Cake Skewers", description: nil, price: 5 },
  { name: "Soda", description: nil, price: 2 },
  { name: "Water", description: nil, price: 1.5 },
  { name: "Bowl of Rice", description: nil, price: 2 }
]

menu_items.each do |item|
  MenuItem.find_or_create_by(name: item[:name]) do |m|
    m.description = item[:description]
    m.price = item[:price]
  end
end


customers = [
  { name: "Kim Minjun", phone: "555-123-4567", address: "123 Main St, Springfield, IL" },
  { name: "Park Jiyeon", phone: "555-987-6543", address: "456 Oak Ave, Chicago, IL" },
  { name: "Lee Seungho", phone: "555-456-7890", address: "789 Pine Rd, Naperville, IL" }
]

customers.each do |customer|
  Customer.find_or_create_by(phone: customer[:phone]) do |c|
    c.name = customer[:name]
    c.address = customer[:address]
  end
end
