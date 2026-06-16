require "test_helper"

module ApplicationCable
  class ConnectionTest < ActionCable::Connection::TestCase
    test "inherits from ActionCable::Connection::Base" do
      assert ApplicationCable::Connection < ActionCable::Connection::Base
    end

    test "connects successfully without authentication" do
      connect
      assert_respond_to connection, :env
    end
  end
end
