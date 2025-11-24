# frozen_string_literal: true

FactoryBot.define do
  factory :todo_list do
    name { Faker::Lorem.words(number: 3).join(' ') }
  end
end
