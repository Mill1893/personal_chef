# --- USERS ---
user = User.create!(email: 'chef@example.com', password: 'password')

# --- MENU ITEMS & INGREDIENTS ---
menu_items = [
  {
    name: 'Seared Salmon with Lemon Dill Sauce',
    description: 'Fresh salmon fillet seared and topped with a tangy lemon dill sauce.',
    ingredients: [
      { name: 'Salmon Fillet', quantity: '2 lbs' },
      { name: 'Lemon', quantity: '2' },
      { name: 'Fresh Dill', quantity: '1/4 cup' },
      { name: 'Olive Oil', quantity: '2 tbsp' },
      { name: 'Salt', quantity: 'to taste' },
      { name: 'Black Pepper', quantity: 'to taste' }
    ]
  },
  {
    name: 'Herb Roasted Chicken',
    description: 'Juicy chicken roasted with fresh herbs and garlic.',
    ingredients: [
      { name: 'Whole Chicken', quantity: '1 (4 lbs)' },
      { name: 'Rosemary', quantity: '2 tbsp' },
      { name: 'Thyme', quantity: '2 tbsp' },
      { name: 'Garlic', quantity: '4 cloves' },
      { name: 'Butter', quantity: '3 tbsp' },
      { name: 'Salt', quantity: 'to taste' },
      { name: 'Black Pepper', quantity: 'to taste' }
    ]
  },
  {
    name: 'Seasonal Vegetable Risotto',
    description: 'Creamy risotto with a medley of seasonal vegetables.',
    ingredients: [
      { name: 'Arborio Rice', quantity: '1.5 cups' },
      { name: 'Vegetable Broth', quantity: '4 cups' },
      { name: 'Parmesan Cheese', quantity: '1/2 cup' },
      { name: 'Asparagus', quantity: '1 bunch' },
      { name: 'Peas', quantity: '1 cup' },
      { name: 'Carrots', quantity: '2' },
      { name: 'Onion', quantity: '1' },
      { name: 'Butter', quantity: '2 tbsp' }
    ]
  }
]

menu_item_records = []
menu_items.each do |item|
  mi = MenuItem.create!(name: item[:name], description: item[:description])
  item[:ingredients].each do |ing|
    Ingredient.create!(name: ing[:name], quantity: ing[:quantity], menu_item: mi)
  end
  menu_item_records << mi
end

# --- DAILY MENUS ---
daily_menus = [
  { date: Date.today, name: 'Dinner Party', user: user },
  { date: Date.today + 1, name: 'Family Meal', user: user }
]
daily_menu_records = daily_menus.map { |attrs| DailyMenu.create!(attrs) }

# --- DAILY MENU ITEMS ---
DailyMenuItem.create!(daily_menu: daily_menu_records[0], menu_item: menu_item_records[0], name: menu_item_records[0].name)
DailyMenuItem.create!(daily_menu: daily_menu_records[0], menu_item: menu_item_records[1], name: menu_item_records[1].name)
DailyMenuItem.create!(daily_menu: daily_menu_records[1], menu_item: menu_item_records[2], name: menu_item_records[2].name)

# --- GROCERY LISTS ---
daily_menu_records.each do |dm|
  GroceryList.create!(daily_menu: dm)
end
