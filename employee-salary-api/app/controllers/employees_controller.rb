class EmployeesController < ApplicationController
  before_action :set_employee, only: %i[show update destroy salary_calculation]
  DEFAULT_PAGE = 1
  DEFAULT_PER_PAGE = 25
  MAX_PER_PAGE = 100

  def index
    employees = Employee.order(created_at: :desc)
    employees = employees.where(country: params[:country]) if params[:country].present?
    employees = employees.where(job_title: params[:job_title]) if params[:job_title].present?
    if params[:q].present?
      query = "%#{params[:q].strip}%"
      employees = employees.where("full_name LIKE ? OR email LIKE ?", query, query)
    end

    page = [params.fetch(:page, DEFAULT_PAGE).to_i, 1].max
    per_page = params.fetch(:per_page, DEFAULT_PER_PAGE).to_i.clamp(1, MAX_PER_PAGE)
    total_count = employees.count
    paginated = employees.offset((page - 1) * per_page).limit(per_page)

    render json: {
      data: paginated.as_json,
      meta: {
        page: page,
        per_page: per_page,
        total_count: total_count,
        total_pages: (total_count.to_f / per_page).ceil
      }
    }, status: :ok
  end

  def show
    render json: @employee, status: :ok
  end

  def create
    employee = Employee.new(employee_params)

    if employee.save
      render json: employee, status: :created
    else
      render json: { errors: employee.errors }, status: :unprocessable_entity
    end
  end

  def update
    if @employee.update(employee_params)
      render json: @employee, status: :ok
    else
      render json: { errors: @employee.errors }, status: :unprocessable_entity
    end
  end

  def destroy
    @employee.destroy!
    head :no_content
  end

  def salary_calculation
    render json: SalaryCalculator.new(@employee).call, status: :ok
  end

  private

  def set_employee
    @employee = Employee.find(params[:id])
  end

  def employee_params
    params.require(:employee).permit(
      :full_name,
      :job_title,
      :country,
      :salary,
      :department,
      :employment_type,
      :email,
      :hire_date
    )
  end
end
