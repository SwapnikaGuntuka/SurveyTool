require "rails_helper"

RSpec.describe Survey, type: :model do
  it "is valid with a question" do
    expect(build(:survey)).to be_valid
  end

  it "is invalid without a question" do
    survey = build(:survey, question: nil)
    expect(survey).not_to be_valid
    expect(survey.errors[:question]).to be_present
  end

  it "returns correct aggregated response counts" do
    survey = create(:survey)
    create(:survey_response, survey: survey, answer: true)
    create(:survey_response, survey: survey, answer: false)
    create(:survey_response, survey: survey, answer: true)
  
    row = Survey.with_response_counts.find(survey.id)
  
    expect(row.total_responses.to_i).to eq(3)
    expect(row.yes_responses.to_i).to eq(2)
    expect(row.no_responses.to_i).to eq(1)
  end
end
