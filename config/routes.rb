Rails.application.routes.draw do
  # Podcasts için edit/update aksiyonlarını devre dışı bıraktık.
  resources :podcasts, except: [:edit, :update]
  
  # Episodes için sadece gerekli rotalar:
  resources :episodes, except: [:edit, :update] do
    member do
      delete :delete_attachment
    end
  end

  root "podcasts#index"
end