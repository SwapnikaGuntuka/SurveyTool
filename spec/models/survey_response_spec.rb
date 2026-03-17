require "rails_helper"

RSpec.describe SurveyResponse, type: :model do
  it "is valid with a boolean answer" do
    expect(build(:survey_response, answer: true)).to be_valid
    expect(build(:survey_response, answer: false)).to be_valid
  end

  it "is invalid when answer is nil" do
    response = build(:survey_response, answer: nil)
    expect(response).not_to be_valid
    expect(response.errors[:answer]).to be_present
  end
end
