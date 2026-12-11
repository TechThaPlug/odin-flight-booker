class BookingsController < ApplicationController
  def new
    @flight = Flight.find(params[:flight_id])
    @num_passengers = params[:num_passengers].to_i

    unless (1..4).cover?(@num_passengers)
      redirect_to root_path, alert: "Invalid passenger count."
      return
    end

    @booking = @flight.bookings.build

    @num_passengers.times do
      @booking.passengers.build
    end
  end

  def create
    @booking = Booking.new(booking_params)

    if @booking.passengers.empty? || @booking.passengers.size > 4
      @booking.errors.add(:passengers, "must be between 1 and 4")
      @flight = @booking.flight
      @num_passengers = @booking.passengers.size
      render :new, status: :unprocessable_entity
       elsif @booking.save
      @booking.passengers.each do |passenger|
        PassengerMailer.confirmation_email(passenger).deliver_now
      end

      redirect_to booking_path(@booking),
                  notice: "Your booking was successful!"
    else
      @flight = @booking.flight
      @num_passengers = @booking.passengers.size
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @booking = Booking.includes(:flight, :passengers).find(params[:id])
  end

  private

  def booking_params
    params.require(:booking).permit(
      :flight_id,
      passengers_attributes: [ :name, :email ]
    )
  end
end
