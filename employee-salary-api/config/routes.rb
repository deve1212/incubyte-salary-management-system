Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  resources :employees

  get "/employees/:id/salary_calculation", to: "employees#salary_calculation"

  get "/salary_metrics/by_country", to: "salary_metrics#by_country"
  get "/salary_metrics/by_job_title", to: "salary_metrics#by_job_title"
  get "/salary_metrics/top_job_titles", to: "salary_metrics#top_job_titles"

  # Defines the root path route ("/")
  # root "posts#index"
end
