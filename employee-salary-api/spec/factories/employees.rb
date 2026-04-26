FactoryBot.define do
  factory :employee do
    full_name { Faker::Name.name }
    job_title { Faker::Job.title }
    country { Faker::Address.country }
    department { Faker::Commerce.department(max: 1) }
    employment_type { %w[full_time part_time contractor intern].sample }
    email { Faker::Internet.unique.email }
    hire_date { Faker::Date.backward(days: 2000) }
    salary { Faker::Number.decimal(l_digits: 4, r_digits: 2) }
  end
end
