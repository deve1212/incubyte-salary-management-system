seed_target = ENV.fetch("EMPLOYEE_SEED_COUNT", 10_000).to_i
rng = Random.new(42)

first_names = File.readlines(Rails.root.join("db/seed_data/first_names.txt"), chomp: true).map(&:strip).reject(&:empty?)
last_names = File.readlines(Rails.root.join("db/seed_data/last_names.txt"), chomp: true).map(&:strip).reject(&:empty?)

job_titles = [ "Software Engineer", "Senior Engineer", "Engineering Manager", "QA Engineer", "Product Manager", "HR Business Partner", "Data Analyst", "Finance Analyst", "Designer", "Support Specialist" ]
countries = [ "India", "United States", "Canada", "Germany", "United Kingdom", "Singapore", "Australia" ]
departments = [ "Engineering", "Human Resources", "Finance", "Product", "Design", "Support" ]
employment_types = [ "full_time", "part_time", "contractor", "intern" ]

puts "Seeding #{seed_target} employees..."
start_time = Process.clock_gettime(Process::CLOCK_MONOTONIC)

Employee.delete_all

batch_size = 1_000
timestamp = Time.current
rows = []

seed_target.times do |index|
  first_name = first_names[rng.rand(first_names.length)]
  last_name = last_names[rng.rand(last_names.length)]
  full_name = "#{first_name} #{last_name}"
  country = countries[rng.rand(countries.length)]
  title = job_titles[rng.rand(job_titles.length)]
  department = departments[rng.rand(departments.length)]
  employment_type = employment_types[rng.rand(employment_types.length)]
  salary = rng.rand(35_000..180_000) + rng.rand.round(2)
  hire_date = Date.current - rng.rand(20..2500)
  email = "#{first_name.downcase}.#{last_name.downcase}.#{index}@example.com"

  rows << {
    full_name: full_name,
    job_title: title,
    country: country,
    department: department,
    employment_type: employment_type,
    email: email,
    hire_date: hire_date,
    salary: salary,
    created_at: timestamp,
    updated_at: timestamp
  }

  if rows.length >= batch_size
    Employee.insert_all(rows)
    rows.clear
  end
end

Employee.insert_all(rows) if rows.any?

elapsed = Process.clock_gettime(Process::CLOCK_MONOTONIC) - start_time
puts "Seeded #{Employee.count} employees in #{format('%.2f', elapsed)}s"
#   end
