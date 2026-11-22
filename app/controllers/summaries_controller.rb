class SummariesController < ApplicationController
  def show
    range = DateRange.from_params(
      start_date: params[:start_date],
      end_date: params[:end_date]
    )
    result = SummarizeTrials.new(range: range).call

    render json: {
      unique_users: result.unique_users,
      average_trials_per_user: result.average_trials_per_user
    }
  rescue DateRange::Invalid => e
    render json: { error: e.message }, status: :unprocessable_entity
  end
end
