class AddHrFieldsToEmployees < ActiveRecord::Migration[7.1]
  def change
    add_column :employees, :department, :string
    add_column :employees, :employment_type, :string
    add_column :employees, :email, :string
    add_column :employees, :hire_date, :date

    add_index :employees, :email, unique: true
    add_index :employees, :country
    add_index :employees, :job_title
    add_index :employees, [ :country, :job_title ]
  end
end
