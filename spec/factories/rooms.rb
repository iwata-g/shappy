FactoryBot.define do
  factory :room do
    token { SecureRandom.uuid }
  end
end
