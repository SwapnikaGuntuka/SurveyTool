class Survey < ApplicationRecord
  has_many :survey_responses, dependent: :destroy

  validates :question, presence: true

  def self.with_response_counts
    left_joins(:survey_responses)
      .select(
        "surveys.*",
        "COUNT(survey_responses.id) AS total_responses",
        "SUM(CASE WHEN survey_responses.answer = 1 THEN 1 ELSE 0 END) AS yes_responses",
        "SUM(CASE WHEN survey_responses.answer = 0 THEN 1 ELSE 0 END) AS no_responses",
        "MAX(survey_responses.created_at) AS last_responded_at"
      )
      .group("surveys.id")
      .order(created_at: :desc)
  end
end
