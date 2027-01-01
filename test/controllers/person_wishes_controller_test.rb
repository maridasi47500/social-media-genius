require "test_helper"

class PersonWishesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @person_wish = person_wishes(:one)
  end

  test "should get index" do
    get person_wishes_url
    assert_response :success
  end

  test "should get new" do
    get new_person_wish_url
    assert_response :success
  end

  test "should create person_wish" do
    assert_difference("PersonWish.count") do
      post person_wishes_url, params: { person_wish: { begin_date: @person_wish.begin_date, city_id: @person_wish.city_id, customer_wish_id: @person_wish.customer_wish_id, description: @person_wish.description, end_date: @person_wish.end_date, person_id: @person_wish.person_id, time_spent: @person_wish.time_spent, wish_type: @person_wish.wish_type } }
    end

    assert_redirected_to person_wish_url(PersonWish.last)
  end

  test "should show person_wish" do
    get person_wish_url(@person_wish)
    assert_response :success
  end

  test "should get edit" do
    get edit_person_wish_url(@person_wish)
    assert_response :success
  end

  test "should update person_wish" do
    patch person_wish_url(@person_wish), params: { person_wish: { begin_date: @person_wish.begin_date, city_id: @person_wish.city_id, customer_wish_id: @person_wish.customer_wish_id, description: @person_wish.description, end_date: @person_wish.end_date, person_id: @person_wish.person_id, time_spent: @person_wish.time_spent, wish_type: @person_wish.wish_type } }
    assert_redirected_to person_wish_url(@person_wish)
  end

  test "should destroy person_wish" do
    assert_difference("PersonWish.count", -1) do
      delete person_wish_url(@person_wish)
    end

    assert_redirected_to person_wishes_url
  end
end
