class SalaryMetricsController < ApplicationController
  def by_country
    render json: SalaryMetricsService.by_country(country: params.fetch(:country)), status: :ok
  end

  def by_job_title
    render json: SalaryMetricsService.by_job_title(job_title: params.fetch(:job_title)), status: :ok
  end
end
