require 'rails_helper'

RSpec.describe "ingredients/index", type: :view do
  before(:each) do
    assign(:ingredients, [
      Ingredient.create!(
        name: "Name",
        quantity: "Quantity",
        menu_item: nil
      ),
      Ingredient.create!(
        name: "Name",
        quantity: "Quantity",
        menu_item: nil
      )
    ])
  end

  it "renders a list of ingredients" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Quantity".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
  end
end
