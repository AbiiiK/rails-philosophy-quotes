class CategoriesController < ApplicationController
  # Standard setup for category management
  before_action :set_category, only: %i[show edit update destroy]
  before_action :require_login, except: %i[index show]

  # List all categories alphabetically
  def index
    @categories = Category.all.order(:name)
  end

  # Show quotes in a specific category with proper visibility rules
  def show
    base = @category.quotes.includes(:philosopher, :user)
    @quotes =
      if logged_in? && is_administrator?
        # Admins see all quotes in the category
        base
      elsif logged_in?
        # Regular users see public quotes plus their own private ones
        base.where("is_public = ? OR user_id = ?", true, current_user.id)
      else
        # Guests only see public quotes
        base.where(is_public: true)
      end
  end

  # Form for creating a new category
  def new
    @category = Category.new
  end

  # Save new category to database
  def create
    @category = Category.new(category_params)
    if @category.save
      redirect_to @category, notice: "Category was successfully created."
    else
      # Show form again with validation errors
      render :new, status: :unprocessable_entity
    end
  end

  # Form for editing an existing category
  def edit; end

  # Update category details
  def update
    if @category.update(category_params)
      redirect_to @category, notice: "Category was successfully updated."
    else
      # Show form again with validation errors
      render :edit, status: :unprocessable_entity
    end
  end

  # Remove category from system
  def destroy
    @category.destroy
    redirect_to categories_path, notice: "Category was successfully deleted."
  end

  private

  # Find the specific category we're working with
  def set_category
    @category = Category.find(params[:id])
  end

  # Security: only allow permitted parameters for category data
  def category_params
    params.require(:category).permit(:name)
  end
end