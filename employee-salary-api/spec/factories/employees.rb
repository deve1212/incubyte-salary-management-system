FactoryBot.define do
  factory :employee do
    full_name { Faker::Name.name }
    job_title { Faker::Job.title }
    country { Faker::Address.country }
    salary { Faker::Number.decimal(l_digits: 4, r_digits: 2) }
  end
end
