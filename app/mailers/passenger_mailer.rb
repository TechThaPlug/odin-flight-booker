
class PassengerMailer < ApplicationMailer
  def confirmation_email(passenger)
    @passenger = passenger
    @booking = passenger.booking

    mail(
      to: @passenger.email,
      subject: "Flight Booking Confirmation"
    )
  end
end
