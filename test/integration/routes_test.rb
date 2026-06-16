require "test_helper"

class RoutesTest < ActionDispatch::IntegrationTest
  test "health check route is defined" do
    assert_routing "/up", controller: "rails/health", action: "show"
  end

  test "spree engine is mounted at root" do
    assert_recognizes({ locale: nil, controller: "spree/home", action: "index" }, "/")
  end

  test "spree admin route is recognized" do
    assert_recognizes(
      { controller: "spree/admin/dashboard", action: "show" },
      "/admin"
    )
  end

  test "mission control jobs engine is mounted" do
    route = Rails.application.routes.routes.detect { |r| r.app.app == MissionControl::Jobs::Engine }
    assert route, "MissionControl::Jobs::Engine should be mounted"
  end
end
