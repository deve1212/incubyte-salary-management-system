class Employee < ApplicationRecord
  validates :full_name, presence: true
  validates :job_title, presence: true
  validates :country, presence: true
  validates :salary, presence: true, numericality: { greater_than: 0 }

  validate :country_must_not_be_blank_string

  private

  def country_must_not_be_blank_string
    return if country.is_a?(String) && country.strip.present?

    errors.add(:country, "can't be blank")
  end
end
