require "test_helper"

class CustomerWishesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @customer_wish = customer_wishes(:one)
  end

  test "should get index" do
    get customer_wishes_url
    assert_response :success
  end

  test "should get new" do
    get new_customer_wish_url
    assert_response :success
  end

  test "should create customer_wish" do
    assert_difference("CustomerWish.count") do
      post customer_wishes_url, params: { customer_wish: { firstname: @customer_wish.firstname, fm: @customer_wish.fm, pic: @customer_wish.pic } }
    end

    assert_redirected_to customer_wish_url(CustomerWish.last)
  end

  test "should show customer_wish" do
    get customer_wish_url(@customer_wish)
    assert_response :success
  end

  test "should get edit" do
    get edit_customer_wish_url(@customer_wish)
    assert_response :success
  end

  test "should update customer_wish" do
    patch customer_wish_url(@customer_wish), params: { customer_wish: { firstname: @customer_wish.firstname, fm: @customer_wish.fm, pic: @customer_wish.pic } }
    assert_redirected_to customer_wish_url(@customer_wish)
  end

  test "should destroy customer_wish" do
    assert_difference("CustomerWish.count", -1) do
      delete customer_wish_url(@customer_wish)
    end

    assert_redirected_to customer_wishes_url
  end
end
