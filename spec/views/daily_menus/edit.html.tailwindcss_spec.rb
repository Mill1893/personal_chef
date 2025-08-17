require 'rails_helper'

RSpec.describe "daily_menus/edit", type: :view do
  let(:daily_menu) {
    DailyMenu.create!(
      name: "MyString",
      user: nil
    )
  }

  before(:each) do
    assign(:daily_menu, daily_menu)
  end

  it "renders the edit daily_menu form" do
    render

    assert_select "form[action=?][method=?]", daily_menu_path(daily_menu), "post" do

      assert_select "input[name=?]", "daily_menu[name]"

      assert_select "input[name=?]", "daily_menu[user_id]"
    end
  end
end
