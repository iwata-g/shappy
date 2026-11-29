FactoryBot.define do
  factory :video do
    association :room
    sequence(:url) do |n|
      host = %w[www youtube com].join('.')
      "https://#{host}/watch?v=#{format('vid%08d', n)}"
    end
    category_tag { :hilarious }
  end
end
