# == Schema Information
#
# Table name: daily_menus
#
#  id         :integer          not null, primary key
#  date       :date
#  name       :string
#  user_id    :integer          not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
# Indexes
#
#  index_daily_menus_on_user_id  (user_id)
#

class DailyMenu < ApplicationRecord
  belongs_to :user
  has_many :daily_menu_items, dependent: :destroy
  has_one :grocery_list, dependent: :destroy
  validates :date, presence: true
  belongs_to :user
end
