class FlightsController < ApplicationController
  def index
    @airports = Airport.order(:code)
    @departure_airport_id = params[:departure_airport_id]
    @arrival_airport_id = params[:arrival_airport_id]
    @selected_date = params[:date]
    @num_passengers = params[:num_passengers].presence || "1"

    @available_dates = Flight
                       .order(:start_datetime)
                       .pluck(:start_datetime)
                       .map { |datetime| datetime.to_date }
                       .uniq

    @flights = []

    return unless search_params_present?

    if valid_search?
      @flights = Flight.where(
        departure_airport_id: @departure_airport_id,
        arrival_airport_id: @arrival_airport_id,
        start_datetime: Date.parse(@selected_date).all_day
      ).order(:start_datetime)
    end
  end

  private

  def search_params_present?
    @departure_airport_id.present? &&
      @arrival_airport_id.present? &&
      @selected_date.present?
  end

  def valid_search?
    Airport.exists?(id: @departure_airport_id) &&
      Airport.exists?(id: @arrival_airport_id) &&
      @departure_airport_id != @arrival_airport_id &&
      @available_dates.include?(Date.parse(@selected_date)) &&
      (1..4).cover?(@num_passengers.to_i) &&
      @num_passengers.match?(/\A[1-4]\z/)
  rescue Date::Error
    false
  end
end
