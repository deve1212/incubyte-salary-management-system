require "rails_helper"

RSpec.describe SalaryMetricsService do
  describe ".by_country" do
    it "returns min/max/average for a country" do
      create(:employee, country: "India", salary: BigDecimal("100.00"))
      create(:employee, country: "India", salary: BigDecimal("200.00"))

      result = described_class.by_country(country: "India")

      expect(result).to eq(
        country: "India",
        employee_count: 2,
        min: "100.00",
        max: "200.00",
        average: "150.00",
        median: "150.00"
      )
    end

    it "handles single employee (min == max == average)" do
      create(:employee, country: "India", salary: BigDecimal("123.45"))

      result = described_class.by_country(country: "India")

      expect(result).to eq(
        country: "India",
        employee_count: 1,
        min: "123.45",
        max: "123.45",
        average: "123.45",
        median: "123.45"
      )
    end

    it "raises not found when there are no employees" do
      expect { described_class.by_country(country: "India") }.to raise_error(ActiveRecord::RecordNotFound)
    end
  end

  describe ".by_job_title" do
    it "returns metrics for a job title in a country" do
      create(:employee, country: "India", job_title: "Engineer", salary: BigDecimal("100.00"))
      create(:employee, country: "India", job_title: "Engineer", salary: BigDecimal("200.00"))
      create(:employee, country: "United States", job_title: "Engineer", salary: BigDecimal("500.00"))

      result = described_class.by_job_title(job_title: "Engineer", country: "India")

      expect(result).to eq(
        job_title: "Engineer",
        country: "India",
        employee_count: 2,
        average: "150.00",
        min: "100.00",
        max: "200.00"
      )
    end

    it "raises not found when there are no employees" do
      expect { described_class.by_job_title(job_title: "Engineer") }.to raise_error(ActiveRecord::RecordNotFound)
    end
  end

  describe ".top_job_titles_by_country" do
    it "returns sorted job title metrics for country" do
      create(:employee, country: "India", job_title: "Engineer", salary: BigDecimal("100.00"))
      create(:employee, country: "India", job_title: "Engineer", salary: BigDecimal("300.00"))
      create(:employee, country: "India", job_title: "Manager", salary: BigDecimal("400.00"))

      result = described_class.top_job_titles_by_country(country: "India", limit: 2)

      expect(result).to eq(
        [
          { job_title: "Manager", employee_count: 1, average: "400.00" },
          { job_title: "Engineer", employee_count: 2, average: "200.00" }
        ]
      )
    end
  end
end

