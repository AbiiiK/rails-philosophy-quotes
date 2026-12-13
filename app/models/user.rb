class User < ApplicationRecord
  # Handles password security - hashing, salting, and authentication
  has_secure_password
  # Users can have many quotes - if we delete a user, their quotes are also deleted
  has_many :quotes, dependent: :destroy

  # Basic profile information is required
  validates :first_name, :last_name, :email, presence: true
  # Email must be unique and properly formatted
  validates :email, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  # User status can only be one of these predefined values
  validates :status, inclusion: { in: ['Active', 'Suspended', 'Banned'] }, allow_nil: true
  # Password requirements - at least 6 characters when set
  validates :password, length: { minimum: 6 }, if: -> { new_record? || password.present? }
  # Password confirmation must match
  validates :password, confirmation: true, if: -> { password.present? }

  # Set sensible defaults for new users
  before_validation :set_defaults

  private
  def set_defaults
    # New users are active by default
    self.status ||= 'Active'
    # New users are regular users by default (not admins)
    self.is_admin ||= false
  end
end