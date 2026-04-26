class SalaryCalculator
  INDIA_TDS_RATE = BigDecimal("0.10")
  US_TDS_RATE = BigDecimal("0.12")

  def initialize(employee)
    @employee = employee
  end

  def call
    gross = to_money(@employee.salary)
    tds = to_money(gross * tds_rate_for(@employee.country))
    net = to_money(gross - tds)

    {
      gross: format_money(gross),
      tds: format_money(tds),
      net: format_money(net),
      currency: currency_for(@employee.country)
    }
  end

  private

  def tds_rate_for(country)
    case country
    when "India"
      INDIA_TDS_RATE
    when "United States"
      US_TDS_RATE
    else
      BigDecimal("0")
    end
  end

  def currency_for(country)
    case country
    when "India"
      "INR"
    when "United States"
      "USD"
    else
      "USD"
    end
  end

  def to_money(value)
    BigDecimal(value.to_s).round(2)
  end

  def format_money(value)
    format("%.2f", value)
  end
end

