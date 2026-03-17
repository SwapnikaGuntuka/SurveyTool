require "rails_helper"

RSpec.describe "Surveys", type: :request do
  describe "GET /" do
    it "renders the home page" do
      get root_path
      expect(response).to have_http_status(:ok)
    end

    it "lists surveys" do
      survey = create(:survey, question: "First Survey")
      get root_path
      expect(response.body).to include("First Survey")
    end
  end

  describe "POST /surveys" do
    it "creates a survey and redirects to index page" do
      expect do
        post surveys_path, params: { survey: { question: "Ship it?" } }
      end.to change(Survey, :count).by(1)

      expect(response).to redirect_to(root_path)
      follow_redirect!
      expect(response.body).to include("Survey created successfully")
    end

    it "renders errors for invalid survey" do
      post surveys_path, params: { survey: { question: "" } }
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end
