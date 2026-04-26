class SalaryMetricsService
  def self.by_country(country:)
    scope = Employee.where(country: country)
    raise ActiveRecord::RecordNotFound if scope.none?

    min = scope.minimum(:salary)
    max = scope.maximum(:salary)
    avg = scope.average(:salary)

    {
      country: country,
      employee_count: scope.count,
      min: format_money(min),
      max: format_money(max),
      average: format_money(avg),
      median: format_money(median(scope))
    }
  end

  def self.by_job_title(job_title:, country: nil)
    scope = Employee.where(job_title: job_title)
    scope = scope.where(country: country) if country.present?
    raise ActiveRecord::RecordNotFound if scope.none?

    avg = scope.average(:salary)

    {
      job_title: job_title,
      country: country,
      employee_count: scope.count,
      average: format_money(avg),
      min: format_money(scope.minimum(:salary)),
      max: format_money(scope.maximum(:salary))
    }
  end

  def self.top_job_titles_by_country(country:, limit: 5)
    scope = Employee.where(country: country)
    raise ActiveRecord::RecordNotFound if scope.none?

    scope.group(:job_title)
      .select("job_title, COUNT(*) AS employee_count, AVG(salary) AS average_salary")
      .order("average_salary DESC")
      .limit(limit)
      .map do |row|
      {
        job_title: row.job_title,
        employee_count: row.employee_count,
        average: format_money(row.average_salary)
      }
    end
  end

  def self.format_money(value)
    format("%.2f", BigDecimal(value.to_s).round(2))
  end

  def self.median(scope)
    salaries = scope.order(:salary).pluck(:salary)
    mid = salaries.length / 2
    return salaries[mid] if salaries.length.odd?

    (BigDecimal(salaries[mid - 1].to_s) + BigDecimal(salaries[mid].to_s)) / 2
  end

  private_class_method :format_money
  private_class_method :median
end

