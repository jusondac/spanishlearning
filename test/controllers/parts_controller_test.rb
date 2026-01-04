require "test_helper"

class PartsControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get parts_show_url
    assert_response :success
  end
end
