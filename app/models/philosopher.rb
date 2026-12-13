class Philosopher < ApplicationRecord
  # A philosopher can have many quotes - if we delete a philosopher, their quotes are also deleted
  has_many :quotes, dependent: :destroy

  # Combine first and last name for display, with a fallback for unnamed philosophers
  def full_name
    name = "#{first_name} #{last_name}".strip
    name.present? ? name : "Unknown"
  end
end