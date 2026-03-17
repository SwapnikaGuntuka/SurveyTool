FactoryBot.define do
    factory :survey_response do
      survey
      answer { true }
    end
  end