FactoryBot.define do
  factory :character do
    name { Faker::Fantasy::Tolkien.character }
    description { Faker::Lorem.paragraph(sentence_count: 2) }
    strength { rand(8..18) }
    coordination { rand(8..18) }
    health { rand(8..18) }
    beauty { rand(8..18) }
    intellect { rand(8..18) }
    reason { rand(8..18) }
    creativity { rand(8..18) }
    influence { rand(8..18) }
  end
end