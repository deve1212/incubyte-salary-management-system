class SalaryMetricsController < ApplicationController
  def by_country
    render json: SalaryMetricsService.by_country(country: params.fetch(:country)), status: :ok
  rescue KeyError
    render json: { error: "Bad request" }, status: :bad_request
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Not found" }, status: :not_found
  end

  def by_job_title
    render json: SalaryMetricsService.by_job_title(job_title: params.fetch(:job_title)), status: :ok
  rescue KeyError
    render json: { error: "Bad request" }, status: :bad_request
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Not found" }, status: :not_found
  end
end
