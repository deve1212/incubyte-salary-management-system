require "rails_helper"

RSpec.describe "Employees", type: :request do
  describe "GET /employees" do
    it "returns paginated employees with metadata" do
      create_list(:employee, 2)

      get "/employees"

      expect(response).to have_http_status(:ok)
      parsed = JSON.parse(response.body)
      expect(parsed.fetch("data").size).to eq(2)
      expect(parsed.fetch("meta")).to include(
        "page" => 1,
        "per_page" => 25,
        "total_count" => 2,
        "total_pages" => 1
      )
    end

    it "filters by country, job title and search query" do
      create(:employee, full_name: "Ada Lovelace", country: "India", job_title: "Engineer", email: "ada1@example.com")
      create(:employee, full_name: "Alan Turing", country: "India", job_title: "Engineer", email: "alan@example.com")
      create(:employee, full_name: "Grace Hopper", country: "United States", job_title: "Manager", email: "grace@example.com")

      get "/employees", params: { country: "India", job_title: "Engineer", q: "Ada" }

      expect(response).to have_http_status(:ok)
      parsed = JSON.parse(response.body)
      expect(parsed.fetch("data").size).to eq(1)
      expect(parsed.fetch("data").first.fetch("full_name")).to eq("Ada Lovelace")
    end
  end

  describe "GET /employees/:id" do
    it "returns one employee" do
      employee = create(:employee)

      get "/employees/#{employee.id}"

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).fetch("id")).to eq(employee.id)
    end

    it "returns 404 for unknown id" do
      get "/employees/0"

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "POST /employees" do
    it "creates employee with valid params" do
      params = {
        employee: {
          full_name: "Ada Lovelace",
          job_title: "Engineer",
          country: "India",
          department: "Engineering",
          employment_type: "full_time",
          email: "ada@example.com",
          hire_date: "2020-01-01",
          salary: "1000.00"
        }
      }

      post "/employees", params: params

      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body).fetch("full_name")).to eq("Ada Lovelace")
    end

    it "returns 422 with invalid params" do
      params = {
        employee: {
          full_name: "",
          job_title: "",
          country: "",
          department: "",
          employment_type: "",
          email: "",
          hire_date: "",
          salary: ""
        }
      }

      post "/employees", params: params

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "PUT /employees/:id" do
    it "updates employee" do
      employee = create(:employee, full_name: "Old Name")

      put "/employees/#{employee.id}", params: { employee: { full_name: "New Name" } }

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).fetch("full_name")).to eq("New Name")
    end

    it "returns 422 with invalid params" do
      employee = create(:employee)

      put "/employees/#{employee.id}", params: { employee: { salary: "0" } }

      expect(response).to have_http_status(:unprocessable_entity)
    end

    it "returns 404 for unknown id" do
      put "/employees/0", params: { employee: { full_name: "New Name" } }

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "DELETE /employees/:id" do
    it "deletes employee" do
      employee = create(:employee)

      delete "/employees/#{employee.id}"

      expect(response).to have_http_status(:no_content)
      expect(Employee.where(id: employee.id)).not_to exist
    end

    it "returns 404 for unknown id" do
      delete "/employees/0"

      expect(response).to have_http_status(:not_found)
    end
  end
end
