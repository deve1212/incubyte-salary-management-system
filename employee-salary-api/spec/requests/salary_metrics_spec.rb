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
        "min" => "100.00",
        "max" => "200.00",
        "average" => "150.00"
      )
    end

    it "returns 404 when the country has no employees" do
      get "/salary_metrics/by_country", params: { country: "India" }

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "GET /salary_metrics/by_job_title" do
    it "returns average for the given job title" do
      create(:employee, job_title: "Engineer", salary: BigDecimal("100.00"))
      create(:employee, job_title: "Engineer", salary: BigDecimal("200.00"))

      get "/salary_metrics/by_job_title", params: { job_title: "Engineer" }

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)).to eq(
        "job_title" => "Engineer",
        "average" => "150.00"
      )
    end

    it "returns 404 when the job title has no employees" do
      get "/salary_metrics/by_job_title", params: { job_title: "Engineer" }

      expect(response).to have_http_status(:not_found)
    end
  end
end

