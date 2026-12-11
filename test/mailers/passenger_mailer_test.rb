require "test_helper"

class PassengerMailerTest < ActionMailer::TestCase
  test "confirmation email is sent to the passenger" do
    passenger = passengers(:one)

    email = PassengerMailer.confirmation_email(passenger)

    assert_emails 1 do
      email.deliver_now
    end

    assert_equal [ passenger.email ], email.to
    assert_equal "Flight Booking Confirmation", email.subject
    assert_match passenger.name, email.body.encoded
    assert_match passenger.booking.flight.departure_airport.code,
                email.body.encoded
    assert_match passenger.booking.flight.arrival_airport.code,
                email.body.encoded
  end
end