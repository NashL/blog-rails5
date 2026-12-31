# frozen_string_literal: true

# spec/factories/comments.rb
FactoryBot.define do
  factory :comment do
    name { Faker::Name.name }
    description { Faker::Lorem.paragraph }
    association :post
  end
end
