require "test_helper"

class BookingsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @flight = flights(:one)

    @booking = Booking.create!(flight: @flight)

    @booking.passengers.create!(
      name: "Test Passenger",
      email: "passenger@example.com"
    )
  end

  test "should get new" do
    get new_booking_url,
        params: {
          flight_id: @flight.id,
          num_passengers: 1
        }

    assert_response :success
  end

  test "should create booking with passenger" do
    assert_difference [ "Booking.count", "Passenger.count" ], 1 do
      post bookings_url,
           params: {
             booking: {
               flight_id: @flight.id,
               passengers_attributes: {
                 "0" => {
                   name: "Jane Doe",
                   email: "jane@example.com"
                 }
               }
             }
           }
    end

    assert_redirected_to booking_url(Booking.last)
  end

  test "should get show" do
    get booking_url(@booking)

    assert_response :success
  end
end
