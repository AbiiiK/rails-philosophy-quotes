class HomeController < ApplicationController
  # Restrict admin pages to logged-in users and admin-only areas to administrators
  before_action :require_login, only: [:aindex, :your_quotes]
  before_action :require_admin!, only: [:aindex]

  # Public homepage - shows recent public quotes and site statistics
  def index
    # Display 10 most recent public quotes for visitors
    @quotes = Quote.where(is_public: true).order(created_at: :desc).limit(10)
    # Show some categories for browsing
    @categories = Category.limit(10)
    # Site-wide statistics visible to all visitors
    @counts = {
      total: Quote.count,
      public: Quote.where(is_public: true).count,
      users: User.count,
      cats: Category.count
    }
  end

  # Admin dashboard with comprehensive site statistics
  def aindex
    # Detailed stats for admin monitoring
    @stats = {
      users: User.count,
      quotes: Quote.count,
      public: Quote.where(is_public: true).count,
      private: Quote.where(is_public: false).count
    }
    # Recent activity for admin review
    @recent_users = User.order(created_at: :desc).limit(5)
    @recent_quotes = Quote.order(created_at: :desc).limit(5)
  end

  # Standard user's personal dashboard
  def uindex
    # Show current user's quotes with related data for quick loading
    @my_quotes = current_user.quotes.includes(:categories, :philosopher)
    # Personal statistics for the user
    @counts = {
      mine: @my_quotes.count,
      public: @my_quotes.where(is_public: true).count,
      private: @my_quotes.where(is_public: false).count
    }
  end

  # Dedicated page for users to manage all their quotes
  def your_quotes
    # All quotes belonging to the current user
    @quotes = current_user.quotes.includes(:categories, :philosopher)
  end
end