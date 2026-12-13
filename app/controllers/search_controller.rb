class SearchController < ApplicationController
  # Handle search queries for quotes by category
  def index
    # Clean up the search query
    query = params[:category_query].to_s.strip
    
    # Only search if user entered at least 4 characters
    if query.length >= 4
      # Find public quotes that match the category name (case-insensitive)
      @quotematch = Quote.joins(:categories)
                         .where('LOWER(categories.name) LIKE ?', "%#{query.downcase}%")
                         .where(is_public: true).distinct
      # Helpful message if no results found
      flash.now[:alert] = "No matches for '#{query}'" if @quotematch.empty?
    else
      # Don't search if query is too short
      @quotematch = []
      flash.now[:alert] = "Enter at least 4 characters to search."
    end
  end
end