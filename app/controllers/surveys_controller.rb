class SurveysController < ApplicationController
    def index
      @surveys = Survey.with_response_counts
    end
  
    def new
      @survey = Survey.new
    end
  
    def create
      @survey = Survey.new(survey_params)
  
      if @survey.save
        flash[:notice] = "Survey created successfully."
        redirect_to root_path
      else
        flash.now[:alert] = @survey.errors.full_messages.to_sentence
        render :new, status: :unprocessable_entity
      end
    end
  
    def show
      @survey = Survey.find(params[:id])
    end
  
    private
  
    def survey_params
      params.require(:survey).permit(:question)
    end
  end
  