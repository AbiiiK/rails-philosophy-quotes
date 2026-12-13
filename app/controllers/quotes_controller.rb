class QuotesController < ApplicationController
  # Standard setup: find quote for specific actions, require login for most functions
  before_action :set_quote, only: %i[show edit update destroy]
  before_action :require_login, except: [:index, :show]

  # Smart quote listing with different visibility based on user role
  def index
    base = Quote.includes(:user, :categories, :philosopher)
    @quotes = if is_administrator?
                # Admins see everything
                base
              elsif logged_in?
                # Regular users see public quotes plus their own private ones
                base.where(is_public: true).or(base.where(user_id: current_user.id))
              else
                # Guests only see public quotes
                base.where(is_public: true)
              end
  end

  # Display a single quote with full details
  def show; end

  # Form for creating a new quote with category selection
  def new
    @quote = Quote.new
    # Pre-build 3 category slots for the form
    3.times { @quote.quote_categories.build }
  end

  # Form for editing an existing quote
  def edit; end

  # Save a new quote to the database
  def create
    # Associate quote with the current user automatically
    @quote = current_user.quotes.build(quote_params)
    if @quote.save
      redirect_to @quote, notice: "Quote created successfully!"
    else
      # Show form again with validation errors
      render :new, status: :unprocessable_entity
    end
  end

  # Update an existing quote
  def update
    if @quote.update(quote_params)
      redirect_to @quote, notice: "Quote updated successfully!"
    else
      # Show form again with validation errors
      render :edit, status: :unprocessable_entity
    end
  end

  # Remove a quote from the system
  def destroy
    @quote.destroy
    redirect_to quotes_path, notice: "Quote deleted!"
  end

  private

  # Find the specific quote we're working with
  def set_quote; @quote = Quote.find(params[:id]); end

  # Security: only allow permitted parameters for quote data
  def quote_params
    params.require(:quote).permit(:text, :comment, :publication_year, :is_public,
                                  :philosopher_id, quote_categories_attributes: [:id, :category_id, :_destroy])
  end
end