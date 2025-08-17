# == Schema Information
#
# Table name: daily_menu_items
#
#  id            :integer          not null, primary key
#  daily_menu_id :integer          not null
#  menu_item_id  :integer          not null
#  name          :string
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#
# Indexes
#
#  index_daily_menu_items_on_daily_menu_id  (daily_menu_id)
#  index_daily_menu_items_on_menu_item_id   (menu_item_id)
#

class DailyMenuItem < ApplicationRecord
  belongs_to :daily_menu
  belongs_to :menu_item
  validates :menu_item, presence: true
  belongs_to :daily_menu
  belongs_to :menu_item
end
