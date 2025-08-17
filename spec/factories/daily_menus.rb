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

FactoryBot.define do
  factory :daily_menu do
    date { "2025-07-29" }
    name { "MyString" }
    user { nil }
  end
end
