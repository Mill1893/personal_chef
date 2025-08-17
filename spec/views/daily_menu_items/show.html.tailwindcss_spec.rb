require 'rails_helper'

RSpec.describe "daily_menu_items/show", type: :view do
  before(:each) do
    assign(:daily_menu_item, DailyMenuItem.create!(
      daily_menu: nil,
      menu_item: nil,
      name: "Name"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(/Name/)
  end
end
