class SalaryMetricsController < ApplicationController
  def by_country
    render json: SalaryMetricsService.by_country(country: params.fetch(:country)), status: :ok
  end

  def by_job_title
    render json: SalaryMetricsService.by_job_title(
      job_title: params.fetch(:job_title),
      country: params[:country]
    ), status: :ok
  end

  def top_job_titles
    country = params.fetch(:country)
    limit = params.fetch(:limit, 5).to_i.clamp(1, 20)
    render json: {
      country: country,
      top_job_titles: SalaryMetricsService.top_job_titles_by_country(country: country, limit: limit)
    }, status: :ok
  end
end
