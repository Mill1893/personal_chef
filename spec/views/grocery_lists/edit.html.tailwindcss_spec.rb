require 'rails_helper'

RSpec.describe "grocery_lists/edit", type: :view do
  let(:grocery_list) {
    GroceryList.create!(
      daily_menu: nil
    )
  }

  before(:each) do
    assign(:grocery_list, grocery_list)
  end

  it "renders the edit grocery_list form" do
    render

    assert_select "form[action=?][method=?]", grocery_list_path(grocery_list), "post" do

      assert_select "input[name=?]", "grocery_list[daily_menu_id]"
    end
  end
end
