class Quote < ApplicationRecord
  # Every quote belongs to a user who added it
  belongs_to :user
  # Quotes can optionally be linked to a specific philosopher
  belongs_to :philosopher, optional: true
  # Quotes can have multiple categories through the join table
  has_many :quote_categories, dependent: :destroy
  has_many :categories, through: :quote_categories

  # Allow creating categories along with the quote in one form
  accepts_nested_attributes_for :quote_categories, reject_if: :all_blank, allow_destroy: true

  # Basic validations - every quote must have text and a clear visibility setting
  validates :text, presence: true
  validates :is_public, inclusion: { in: [true, false] }
  
  # Custom validations to enforce business rules
  validate :has_at_least_one_category
  validate :max_three_categories

  private

  # Make sure every quote has at least one category for organization
  def has_at_least_one_category
    if quote_categories.reject(&:marked_for_destruction?).empty?
      errors.add(:base, "Please select at least one category for your quote")
    end
  end

  # Prevent quotes from having too many categories (keep things organized)
  def max_three_categories
    if quote_categories.reject(&:marked_for_destruction?).size > 3
      errors.add(:base, "You can select up to 3 categories maximum")
    end
  end
end