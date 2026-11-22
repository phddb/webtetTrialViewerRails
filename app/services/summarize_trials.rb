class SummarizeTrials
  Result = Struct.new(:unique_users, :average_trials_per_user, keyword_init: true)

  def initialize(range:)
    @range = range
  end

  def call
    scoped = Trial.filtered_by_start_time(@range).where.not(cookie: [nil, ""])
    unique_users = scoped.distinct.count(:cookie)
    trial_count = scoped.count

    average =
      if unique_users.zero?
        nil
      else
        trial_count.to_f / unique_users
      end

    Result.new(unique_users: unique_users, average_trials_per_user: average)
  end
end
