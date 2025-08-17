class PortfolioController < ApplicationController
  def show
    @menu_items = MenuItem.order(:name)
    @daily_menus = DailyMenu.order(date: :desc)
  end
end
