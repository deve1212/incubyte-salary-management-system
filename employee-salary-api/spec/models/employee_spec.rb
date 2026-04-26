require "rails_helper"

RSpec.describe Employee, type: :model do
  describe "validations" do
    subject(:employee) do
      described_class.new(
        full_name: "Ada Lovelace",
        job_title: "Engineer",
        country: "India",
        department: "Engineering",
        employment_type: "full_time",
        email: "ada@example.com",
        hire_date: Date.new(2020, 1, 1),
        salary: 1000.00
      )
    end

    it { is_expected.to validate_presence_of(:full_name) }
    it { is_expected.to validate_presence_of(:job_title) }
    it { is_expected.to validate_presence_of(:country) }
    it { is_expected.to validate_presence_of(:department) }
    it { is_expected.to validate_presence_of(:employment_type) }
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_presence_of(:hire_date) }
    it { is_expected.to validate_presence_of(:salary) }

    it { is_expected.to validate_numericality_of(:salary).is_greater_than(0) }
    it { is_expected.to validate_uniqueness_of(:email) }

    it "rejects blank country values" do
      employee.country = "   "
      expect(employee).not_to be_valid
      expect(employee.errors[:country]).to be_present
    end

    it "rejects invalid employment type values" do
      employee.employment_type = "seasonal"
      expect(employee).not_to be_valid
      expect(employee.errors[:employment_type]).to include("is not included in the list")
    end

    it "rejects future hire date" do
      employee.hire_date = Date.current + 1.day
      expect(employee).not_to be_valid
      expect(employee.errors[:hire_date]).to include("cannot be in the future")
    end
  end
end
