class CreateDailyMenus < ActiveRecord::Migration[8.0]
  def change
    create_table :daily_menus do |t|
      t.date :date
      t.string :name
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
