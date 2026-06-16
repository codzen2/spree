require "test_helper"

class ApplicationJobTest < ActiveSupport::TestCase
  test "inherits from ActiveJob::Base" do
    assert ApplicationJob < ActiveJob::Base
  end

  test "can be used as a base class for custom jobs" do
    job_class = Class.new(ApplicationJob) do
      def perform
        "executed"
      end
    end

    assert job_class < ApplicationJob
  end
end
