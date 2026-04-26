require "rails_helper"

RSpec.describe "Salary metrics", type: :request do
  describe "GET /salary_metrics/by_country" do
    it "returns min/max/average for the given country" do
      create(:employee, country: "India", salary: BigDecimal("100.00"))
      create(:employee, country: "India", salary: BigDecimal("200.00"))

      get "/salary_metrics/by_country", params: { country: "India" }

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)).to eq(
        "country" => "India",
        "employee_count" => 2,
        "min" => "100.00",
        "max" => "200.00",
        "average" => "150.00",
        "median" => "150.00"
      )
    end

    it "returns 404 when the country has no employees" do
      get "/salary_metrics/by_country", params: { country: "India" }

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "GET /salary_metrics/by_job_title" do
    it "returns average for the given job title in a country" do
      create(:employee, country: "India", job_title: "Engineer", salary: BigDecimal("100.00"))
      create(:employee, country: "India", job_title: "Engineer", salary: BigDecimal("200.00"))
      create(:employee, country: "United States", job_title: "Engineer", salary: BigDecimal("500.00"))

      get "/salary_metrics/by_job_title", params: { country: "India", job_title: "Engineer" }

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)).to eq(
        "job_title" => "Engineer",
        "country" => "India",
        "employee_count" => 2,
        "average" => "150.00",
        "min" => "100.00",
        "max" => "200.00"
      )
    end

    it "returns 404 when the job title has no employees" do
      get "/salary_metrics/by_job_title", params: { job_title: "Engineer" }

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "GET /salary_metrics/top_job_titles" do
    it "returns top paying job titles for the country" do
      create(:employee, country: "India", job_title: "Engineer", salary: BigDecimal("100.00"))
      create(:employee, country: "India", job_title: "Engineer", salary: BigDecimal("200.00"))
      create(:employee, country: "India", job_title: "Manager", salary: BigDecimal("300.00"))

      get "/salary_metrics/top_job_titles", params: { country: "India", limit: 2 }

      expect(response).to have_http_status(:ok)
      parsed = JSON.parse(response.body)
      expect(parsed.fetch("country")).to eq("India")
      expect(parsed.fetch("top_job_titles").length).to eq(2)
      expect(parsed.fetch("top_job_titles").first.fetch("job_title")).to eq("Manager")
    end
  end
end
