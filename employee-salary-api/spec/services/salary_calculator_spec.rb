require "rails_helper"

RSpec.describe SalaryCalculator do
  describe "#call" do
    it "calculates 10% TDS for India" do
      employee = build(:employee, country: "India", salary: BigDecimal("1000.00"))

      result = described_class.new(employee).call

      expect(result).to eq(
        gross: "1000.00",
        tds: "100.00",
        net: "900.00",
        currency: "INR"
      )
    end

    it "calculates 12% TDS for United States" do
      employee = build(:employee, country: "United States", salary: BigDecimal("1000.00"))

      result = described_class.new(employee).call

      expect(result).to eq(
        gross: "1000.00",
        tds: "120.00",
        net: "880.00",
        currency: "USD"
      )
    end

    it "calculates no deductions for other countries" do
      employee = build(:employee, country: "Germany", salary: BigDecimal("1000.00"))

      result = described_class.new(employee).call

      expect(result).to eq(
        gross: "1000.00",
        tds: "0.00",
        net: "1000.00",
        currency: "USD"
      )
    end
  end
end

