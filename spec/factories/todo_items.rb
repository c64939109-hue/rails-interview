# frozen_string_literal: true

FactoryBot.define do
  factory :todo_item do
    name { Faker::Lorem.word }
    description { Faker::Lorem.sentence }
    completed { false }
    association :todo_list
  end
end
