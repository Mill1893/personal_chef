json.extract! daily_menu, :id, :date, :name, :user_id, :created_at, :updated_at
json.url daily_menu_url(daily_menu, format: :json)
