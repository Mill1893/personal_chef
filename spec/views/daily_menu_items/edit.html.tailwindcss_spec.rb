require 'rails_helper'

RSpec.describe "daily_menu_items/edit", type: :view do
  let(:daily_menu_item) {
    DailyMenuItem.create!(
      daily_menu: nil,
      menu_item: nil,
      name: "MyString"
    )
  }

  before(:each) do
    assign(:daily_menu_item, daily_menu_item)
  end

  it "renders the edit daily_menu_item form" do
    render

    assert_select "form[action=?][method=?]", daily_menu_item_path(daily_menu_item), "post" do

      assert_select "input[name=?]", "daily_menu_item[daily_menu_id]"

      assert_select "input[name=?]", "daily_menu_item[menu_item_id]"

      assert_select "input[name=?]", "daily_menu_item[name]"
    end
  end
end
