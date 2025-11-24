# frozen_string_literal: true

Rails.application.routes.draw do
  namespace :api do
    resources :todo_lists, only: %i[index], path: :todolists do
      resources :todo_items, only: %i[create update destroy show], path: :todoitems
    end
  end

  resources :todo_lists, only: %i[index new show], path: :todolists do
    post :complete_all
  end
end
