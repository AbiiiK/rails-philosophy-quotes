class QuoteCategory < ApplicationRecord
  # This is a join table that connects quotes to categories (many-to-many relationship)
  belongs_to :quote
  belongs_to :category
end