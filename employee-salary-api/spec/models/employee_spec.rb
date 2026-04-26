require "rails_helper"

RSpec.describe Employee, type: :model do
  describe "validations" do
    subject(:employee) { described_class.new(full_name: "Ada Lovelace", job_title: "Engineer", country: "India", salary: 1000.00) }

    it { is_expected.to validate_presence_of(:full_name) }
    it { is_expected.to validate_presence_of(:job_title) }
    it { is_expected.to validate_presence_of(:country) }
    it { is_expected.to validate_presence_of(:salary) }

    it { is_expected.to validate_numericality_of(:salary).is_greater_than(0) }

    it "rejects blank country strings" do
      employee.country = "   "
      expect(employee).not_to be_valid
      expect(employee.errors[:country]).to be_present
    end
  end
end

