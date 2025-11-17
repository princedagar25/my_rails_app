Rails.application.routes.draw do
  devise_for :users

  root to: "home#index"

  # Posts not nested (for show, new, create, edit, update, destroy)
  resources :posts do 
    resource :like , only: [:create, :destroy]
    resources :likes , only: [ :index ] 
    resources :comments , only: [ :index , :new , :create , :destroy , :edit , :update ]
  end

  





  # Users index and destroy
  resources :users, only: [:index, :destroy], constraints: { id: /\d+/ } do
    # Follow/Unfollow using member routes
    member do
      post 'follow'
      delete 'unfollow'
    end

    # Nested posts#index (View posts of a specific user)
    resources :posts, only: [:index]
  end
end
