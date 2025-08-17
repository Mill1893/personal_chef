require 'rails_helper'

RSpec.describe "daily_menus/show", type: :view do
  before(:each) do
    assign(:daily_menu, DailyMenu.create!(
      name: "Name",
      user: nil
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(//)
  end
end
