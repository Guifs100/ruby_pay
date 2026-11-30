Rails.application.routes.draw do
  scope '/api/v1' do
    devise_for :users,
               path: '',
               path_names: {
                 sign_in: 'login',
                 sign_out: 'logout',
                 registration: 'signup'
               },
               controllers: {
                 sessions: 'users/sessions',
                 registrations: 'users/registrations'
               }
  end

  namespace :api do
    namespace :v1 do
      resources :payments, only: [:index, :create] do
        member do
          patch :confirm
        end
      end
    end
  end
end
