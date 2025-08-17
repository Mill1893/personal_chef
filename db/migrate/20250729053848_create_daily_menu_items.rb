class CreateDailyMenuItems < ActiveRecord::Migration[8.0]
  def change
    create_table :daily_menu_items do |t|
      t.references :daily_menu, null: false, foreign_key: true
      t.references :menu_item, null: false, foreign_key: true
      t.string :name

      t.timestamps
    end
  end
end
