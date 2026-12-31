# frozen_string_literal: true

# spec/factories/posts.rb
FactoryBot.define do
  factory :post do
    title { Faker::Book.title }
    content { Faker::Lorem.paragraph }
  end
end
