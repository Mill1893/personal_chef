json.extract! daily_menu_item, :id, :daily_menu_id, :menu_item_id, :name, :created_at, :updated_at
json.url daily_menu_item_url(daily_menu_item, format: :json)
