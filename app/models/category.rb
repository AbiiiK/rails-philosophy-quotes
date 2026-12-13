class Category < ApplicationRecord
  # Categories can be linked to many quotes through the join table
  has_many :quote_categories, dependent: :destroy
  has_many :quotes, through: :quote_categories
end