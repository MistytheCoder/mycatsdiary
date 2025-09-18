require 'rails_helper'

RSpec.describe "Jobs API", type: :request do
  describe "GET /jobs" do
    it "returns all jobs" do
      Job.create!(url: "https://example.com", employer_name: "Acme", job_title: "Engineer")

      get "/jobs"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)

      expect(json["jobs"].length).to eq(1)
      expect(json["jobs"].first["employer_name"]).to eq("Acme")
    end
  end

  describe "POST /jobs" do
    it "creates a job" do
      post "/jobs", params: { job: { url: "https://example.com", employer_name: "Acme", job_title: "Engineer" } }

      expect(response).to have_http_status(:created)
      json = JSON.parse(response.body)

      expect(json["job"]["job_title"]).to eq("Engineer")
    end
  end

  describe "GET /jobs/:id" do
    it "returns a single job" do
      job = Job.create!(url: "https://example.com", employer_name: "Acme", job_title: "Engineer")

      get "/jobs/#{job.id}"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)

      expect(json["job"]["id"]).to eq(job.id)
      expect(json["job"]["employer_name"]).to eq("Acme")
    end
  end
end
