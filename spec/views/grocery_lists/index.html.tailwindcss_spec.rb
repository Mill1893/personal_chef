require 'rails_helper'

RSpec.describe "grocery_lists/index", type: :view do
  before(:each) do
    assign(:grocery_lists, [
      GroceryList.create!(
        daily_menu: nil
      ),
      GroceryList.create!(
        daily_menu: nil
      )
    ])
  end

  it "renders a list of grocery_lists" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
  end
end
