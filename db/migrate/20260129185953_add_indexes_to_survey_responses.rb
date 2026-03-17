class AddIndexesToSurveyResponses < ActiveRecord::Migration[8.1]
  def change
    add_index :survey_responses, [:survey_id, :answer]
  end
end