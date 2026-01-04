class CategoriesController < ApplicationController
  def index
    @categories = Category.includes(:parts).all
  end
end
