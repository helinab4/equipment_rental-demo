require_relative "user"
require_relative "equipment"
require_relative "rental"

# Create users
user1 = User.new(
  id: 1,
  name: "Sara",
  role: "student"
)

user2 = User.new(
  id: 2,
  name: "John",
  role: "assistant"
)

# Create equipment
camera = Equipment.new(
  id: 1,
  name: "Camera",
  category: "Electronics"
)

laptop = Equipment.new(
  id: 2,
  name: "Laptop",
  category: "Computers"
)

# Create valid rental
rental1 = Rental.new(
  user: user1,
  equipment: camera
)

puts "Rental created:"
puts "#{user1.name} rented #{camera.name}"
puts "Status: #{rental1.status}"

# Try conflicting rental
begin
  Rental.new(
    user: user2,
    equipment: camera
  )
rescue RentalError => e
  puts "Conflict blocked:"
  puts e.message
end

# Cancel first rental
rental1.cancel

puts "Rental cancelled"
puts "Camera available? #{camera.available?}"

# Rent again after cancellation
rental2 = Rental.new(
  user: user2,
  equipment: camera
)

puts "New rental created:"
puts "#{user2.name} rented #{camera.name}"
puts "Status: #{rental2.status}"
puts "Equipment Rental System Demo Complete"