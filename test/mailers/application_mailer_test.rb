require "test_helper"

class ApplicationMailerTest < ActiveSupport::TestCase
  test "inherits from ActionMailer::Base" do
    assert ApplicationMailer < ActionMailer::Base
  end

  test "default from address is set" do
    assert_equal "from@example.com", ApplicationMailer.default[:from]
  end

  test "uses mailer layout" do
    assert_includes ApplicationMailer._layout, "mailer"
  end
end
