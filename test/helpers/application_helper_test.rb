require "test_helper"

class ApplicationHelperTest < ActionView::TestCase
  test "ApplicationHelper is a module" do
    assert_kind_of Module, ApplicationHelper
  end

  test "is available in the view context" do
    view = ActionView::Base.new(ActionView::LookupContext.new([]), {}, nil)
    view.extend(ApplicationHelper)
    assert view.is_a?(ApplicationHelper)
  end
end
