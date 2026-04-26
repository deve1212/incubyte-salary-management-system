require "rails_helper"

RSpec.describe "Salary calculation", type: :request do
  it "returns gross/tds/net for an employee in India" do
    employee = create(:employee, country: "India", salary: BigDecimal("1000.00"))

    get "/employees/#{employee.id}/salary_calculation"

    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body)).to eq(
      "gross" => "1000.00",
      "tds" => "100.00",
      "net" => "900.00",
      "currency" => "INR"
    )
  end

  it "returns gross/tds/net for an employee in United States" do
    employee = create(:employee, country: "United States", salary: BigDecimal("1000.00"))

    get "/employees/#{employee.id}/salary_calculation"

    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body)).to eq(
      "gross" => "1000.00",
      "tds" => "120.00",
      "net" => "880.00",
      "currency" => "USD"
    )
  end

  it "returns gross/tds/net for an employee in other countries" do
    employee = create(:employee, country: "Germany", salary: BigDecimal("1000.00"))

    get "/employees/#{employee.id}/salary_calculation"

    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body)).to eq(
      "gross" => "1000.00",
      "tds" => "0.00",
      "net" => "1000.00",
      "currency" => "USD"
    )
  end

  it "returns 404 for unknown employee ID" do
    get "/employees/0/salary_calculation"

    expect(response).to have_http_status(:not_found)
  end
end

