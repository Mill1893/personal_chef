require 'rails_helper'

RSpec.describe "daily_menu_items/index", type: :view do
  before(:each) do
    assign(:daily_menu_items, [
      DailyMenuItem.create!(
        daily_menu: nil,
        menu_item: nil,
        name: "Name"
      ),
      DailyMenuItem.create!(
        daily_menu: nil,
        menu_item: nil,
        name: "Name"
      )
    ])
  end

  it "renders a list of daily_menu_items" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
  end
end
