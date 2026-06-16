class ApplicationJob < ActiveJob::Base
  retry_on ActiveRecord::Deadlocked, wait: :polynomially_longer, attempts: 5

  discard_on ActiveJob::DeserializationError do |job, error|
    Rails.logger.error(
      "Discarded #{job.class.name} (#{job.job_id}): #{error.message}"
    )
  end
end
