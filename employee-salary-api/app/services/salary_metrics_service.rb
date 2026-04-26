class SalaryMetricsService
  def self.by_country(country:)
    scope = Employee.where(country: country)
    raise ActiveRecord::RecordNotFound if scope.none?

    min = scope.minimum(:salary)
    max = scope.maximum(:salary)
    avg = scope.average(:salary)

    {
      country: country,
      min: format_money(min),
      max: format_money(max),
      average: format_money(avg)
    }
  end

  def self.by_job_title(job_title:)
    scope = Employee.where(job_title: job_title)
    raise ActiveRecord::RecordNotFound if scope.none?

    avg = scope.average(:salary)

    {
      job_title: job_title,
      average: format_money(avg)
    }
  end

  def self.format_money(value)
    format("%.2f", BigDecimal(value.to_s).round(2))
  end

  private_class_method :format_money
end

