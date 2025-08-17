require 'rails_helper'

RSpec.describe "daily_menu_items/new", type: :view do
  before(:each) do
    assign(:daily_menu_item, DailyMenuItem.new(
      daily_menu: nil,
      menu_item: nil,
      name: "MyString"
    ))
  end

  it "renders new daily_menu_item form" do
    render

    assert_select "form[action=?][method=?]", daily_menu_items_path, "post" do

      assert_select "input[name=?]", "daily_menu_item[daily_menu_id]"

      assert_select "input[name=?]", "daily_menu_item[menu_item_id]"

      assert_select "input[name=?]", "daily_menu_item[name]"
    end
  end
end
