require "test_helper"

module ApplicationCable
  class ChannelTest < ActionCable::Channel::TestCase
    test "inherits from ActionCable::Channel::Base" do
      assert ApplicationCable::Channel < ActionCable::Channel::Base
    end
  end
end
