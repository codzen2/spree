require "test_helper"

class ApplicationControllerTest < ActionDispatch::IntegrationTest
  test "inherits from ActionController::Base" do
    assert ApplicationController < ActionController::Base
  end

  test "health check endpoint returns success" do
    get rails_health_check_path
    assert_response :ok
  end
end
