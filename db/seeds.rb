Airport.destroy_all
Flight.destroy_all

airports = [
  { code: "NBO" },
  { code: "JFK" },
  { code: "LHR" },
  { code: "DXB" },
  { code: "CDG" }
].index_by { |airport| airport[:code] }.transform_values do |attributes|
  Airport.create!(attributes)
end

flights = [
  [ "NBO", "JFK", "2027-01-10 08:00", 900 ],
  [ "NBO", "JFK", "2027-01-10 14:30", 890 ],
  [ "NBO", "LHR", "2027-01-10 09:15", 510 ],
  [ "NBO", "DXB", "2027-01-11 06:00", 300 ],
  [ "JFK", "LHR", "2027-01-11 10:00", 420 ],
  [ "LHR", "CDG", "2027-01-12 12:00", 75 ],
  [ "DXB", "NBO", "2027-01-12 16:00", 300 ],
  [ "CDG", "JFK", "2027-01-13 11:00", 480 ],
  [ "JFK", "NBO", "2027-01-14 18:00", 840 ],
  [ "LHR", "DXB", "2027-01-14 20:00", 420 ]
]

flights.each do |departure, arrival, start_time, duration|
  Flight.create!(
    departure_airport: airports.fetch(departure),
    arrival_airport: airports.fetch(arrival),
    start_datetime: Time.zone.parse(start_time),
    duration: duration
  )
end

puts "Created #{Airport.count} airports and #{Flight.count} flights."
