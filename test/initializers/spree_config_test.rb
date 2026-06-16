require "test_helper"

class SpreeConfigTest < ActiveSupport::TestCase
  test "Spree user class is configured" do
    assert_equal "Spree::User", Spree.user_class.to_s
  end

  test "Spree::Core::Engine is defined" do
    assert defined?(Spree::Core::Engine)
  end

  test "mission control base controller is set to Spree admin" do
    assert_equal "Spree::Admin::BaseController",
      Rails.application.config.mission_control.jobs.base_controller_class
  end
end
