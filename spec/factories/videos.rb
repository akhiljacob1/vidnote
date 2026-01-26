FactoryBot.define do
  factory :video do
    sequence(:title) { |n| "Test Video #{n}" }
    mux_playback_id { "EcHgOK9coz5K4rjSwOkoE7Y7O01201YMIC200RI6lNxnhs" }
  end
end
