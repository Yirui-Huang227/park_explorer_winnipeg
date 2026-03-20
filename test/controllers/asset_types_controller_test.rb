require "test_helper"

class AssetTypesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get asset_types_index_url
    assert_response :success
  end

  test "should get show" do
    get asset_types_show_url
    assert_response :success
  end
end
