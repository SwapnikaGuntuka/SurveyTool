class SurveyResponsesController < ApplicationController
    def create
      survey = Survey.find(params[:survey_id])
  
      answer = normalize_answer(params[:answer])
      unless [true, false].include?(answer)
        flash[:alert] = "Please choose Yes or No."
        redirect_to survey_path(survey)
        return
      end
  
      survey.survey_responses.create!(answer: answer)
      flash[:notice] = "Response submitted for '#{survey.question}'"
      redirect_to root_path
    end
  
    private
  
    def normalize_answer(value)
      case value
      when "yes" then true
      when "no"  then false
      else nil
      end
    end
  end