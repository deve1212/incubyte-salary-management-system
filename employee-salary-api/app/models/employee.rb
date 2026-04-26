class Employee < ApplicationRecord
  validates :full_name, presence: true
  validates :job_title, presence: true
  validates :country, presence: true
  validates :department, presence: true
  validates :employment_type, presence: true
  validates :email, presence: true, uniqueness: true
  validates :hire_date, presence: true
  validates :salary, presence: true, numericality: { greater_than: 0 }
  validates :employment_type, inclusion: { in: %w[full_time part_time contractor intern] }

  validate :country_must_not_be_blank_string, :hire_date_cannot_be_in_future

  private

  def country_must_not_be_blank_string
    return if country.is_a?(String) && country.strip.present?

    errors.add(:country, "can't be blank")
  end

  def hire_date_cannot_be_in_future
    return if hire_date.blank? || hire_date <= Date.current

    errors.add(:hire_date, "cannot be in the future")
  end
end
