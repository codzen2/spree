require "test_helper"

class ApplicationRecordTest < ActiveSupport::TestCase
  test "inherits from ActiveRecord::Base" do
    assert ApplicationRecord < ActiveRecord::Base
  end

  test "is an abstract class" do
    assert ApplicationRecord.abstract_class?
  end

  test "is not directly instantiable as a persisted record" do
    assert_raises(NotImplementedError) { ApplicationRecord.create! }
  end
end
