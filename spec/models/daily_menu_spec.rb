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

require 'rails_helper'

RSpec.describe DailyMenu, type: :model do
  pending "add some examples to (or delete) #{__FILE__}"
end
