module SurveysHelper
    def survey_response_summary(yes:, no:, total:)
      if total.positive?
        safe_join(
          [
            "Yes: #{percentage(yes, total)}%",
            "No: #{percentage(no, total)}%",
            "Total: #{total}"
          ],
          " | "
        )
      else
        "No responses yet"
      end
    end

    def last_responded_label(timestamp)
      return "No responses yet" if timestamp.blank?
    
      time =
        case timestamp
        when Time
          timestamp
        else
          Time.zone.parse(timestamp.to_s)
        end
    
      "Last responded: #{time.strftime('%b %d, %Y %H:%M')}"
    end
  
    private
  
    def percentage(count, total)
      ((count * 100.0) / total).round(1)
    end
  end
  