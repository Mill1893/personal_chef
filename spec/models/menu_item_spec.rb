# == Schema Information
#
# Table name: menu_items
#
#  id          :integer          not null, primary key
#  name        :string
#  description :text
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#

require 'rails_helper'

RSpec.describe MenuItem, type: :model do
  pending "add some examples to (or delete) #{__FILE__}"
end
