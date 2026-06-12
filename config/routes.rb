Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token

  root "dashboard#index"

  resource :profile, only: %i[ show edit update ], controller: "profiles"
  resources :notifications, only: %i[ index ] do
    member { patch :mark_read }
    collection { patch :mark_all_read }
  end

  get "leave_calendar", to: "leave_calendar#index", as: :leave_calendar
  get "organization_chart", to: "organization_chart#index", as: :organization_chart
  get "analytics", to: "analytics#index", as: :analytics

  resources :departments
  resources :positions
  resources :employees
  resources :leave_requests, except: %i[ edit update destroy ] do
    member do
      post :approve
      post :reject
      post :cancel
    end
  end
  resources :attendances
  resources :announcements do
    member { patch :publish }
  end
  resources :documents do
    member { get :download }
  end
  resources :payroll_summaries
  resources :audit_logs, only: %i[ index ]
  resources :reports, only: %i[ index ] do
    collection { get :export }
  end

  resources :performance_reviews
  resources :job_postings do
    resources :job_applications, only: %i[ create ]
  end
  resources :job_applications, only: %i[ update ]
  resources :onboarding_templates do
    member { post :assign }
  end
  resources :employee_onboarding_tasks, only: %i[ update ]
  resources :shifts
  resources :shift_assignments, only: %i[ create destroy ]
  resources :overtime_records, only: %i[ index new create ] do
    member do
      post :approve
      post :reject
    end
  end
  resources :profile_change_requests, only: %i[ index ] do
    member do
      post :approve
      post :reject
    end
  end

  namespace :api do
    namespace :v1 do
      resources :employees, only: %i[ index show ]
      resources :leave_requests, only: %i[ index create ]
      resources :notifications, only: %i[ index ]
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
