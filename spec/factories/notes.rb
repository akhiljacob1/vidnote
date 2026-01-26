FactoryBot.define do
  factory :note do
    video
    sequence(:content) { |n| "Test note #{n}" }
    timestamp { 30 }
  end
end
