require "rails_helper"

RSpec.describe "SurveyResponses", type: :request do
  describe "POST /surveys/:survey_id/survey_responses" do
    it "records a yes response" do
      survey = create(:survey)

      expect do
        post survey_survey_responses_path(survey), params: { answer: "yes" }
      end.to change(SurveyResponse, :count).by(1)

      resp = SurveyResponse.last
      expect(resp.survey_id).to eq(survey.id)
      expect(resp.answer).to eq(true)
      expect(resp.created_at).to be_present
      expect(response).to redirect_to(root_path)
    end

    it "records a no response" do
      survey = create(:survey)

      expect do
        post survey_survey_responses_path(survey), params: { answer: "no" }
      end.to change(SurveyResponse, :count).by(1)

      expect(SurveyResponse.last.answer).to eq(false)
    end

    it "rejects answers that are not yes/no" do
      survey = create(:survey)
    
      post survey_survey_responses_path(survey), params: { answer: "maybe" }
    
      expect(response).to redirect_to(survey_path(survey))
      follow_redirect!
      expect(response.body).to include("Please choose Yes or No")
    end
  end
end
