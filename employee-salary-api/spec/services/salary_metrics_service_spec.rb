require "rails_helper"

RSpec.describe SalaryMetricsService do
  describe ".by_country" do
    it "returns min/max/average for a country" do
      create(:employee, country: "India", salary: BigDecimal("100.00"))
      create(:employee, country: "India", salary: BigDecimal("200.00"))

      result = described_class.by_country(country: "India")

      expect(result).to eq(
        country: "India",
        min: "100.00",
        max: "200.00",
        average: "150.00"
      )
    end

    it "handles single employee (min == max == average)" do
      create(:employee, country: "India", salary: BigDecimal("123.45"))

      result = described_class.by_country(country: "India")

      expect(result).to eq(
        country: "India",
        min: "123.45",
        max: "123.45",
        average: "123.45"
      )
    end

    it "raises not found when there are no employees" do
      expect { described_class.by_country(country: "India") }.to raise_error(ActiveRecord::RecordNotFound)
    end
  end

  describe ".by_job_title" do
    it "returns average for a job title" do
      create(:employee, job_title: "Engineer", salary: BigDecimal("100.00"))
      create(:employee, job_title: "Engineer", salary: BigDecimal("200.00"))

      result = described_class.by_job_title(job_title: "Engineer")

      expect(result).to eq(
        job_title: "Engineer",
        average: "150.00"
      )
    end

    it "raises not found when there are no employees" do
      expect { described_class.by_job_title(job_title: "Engineer") }.to raise_error(ActiveRecord::RecordNotFound)
    end
  end
end

