require 'rails_helper'

RSpec.describe "daily_menus/index", type: :view do
  before(:each) do
    assign(:daily_menus, [
      DailyMenu.create!(
        name: "Name",
        user: nil
      ),
      DailyMenu.create!(
        name: "Name",
        user: nil
      )
    ])
  end

  it "renders a list of daily_menus" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
  end
end
