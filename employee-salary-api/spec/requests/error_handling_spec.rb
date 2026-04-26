require "rails_helper"

RSpec.describe "Error handling", type: :request do
  it "renders 404 JSON for record not found" do
    get "/employees/0"

    expect(response).to have_http_status(:not_found)
    expect(JSON.parse(response.body)).to eq("error" => "Not found")
  end

  it "renders 400 JSON for missing required params" do
    post "/employees", params: {}

    expect(response).to have_http_status(:bad_request)
    expect(JSON.parse(response.body)).to eq("error" => "Bad request")
  end
end

