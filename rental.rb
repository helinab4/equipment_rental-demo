require_relative "errors"

class Rental
  attr_reader :user, :equipment, :status, :created_at

  def initialize(user:, equipment:)
    raise RentalError, "Equipment already rented" unless equipment.available?

    @user = user
    @equipment = equipment
    @status = "active"
    @created_at = Time.now

    equipment.assign_rental(self)
  end

  def cancel
    @status = "cancelled"
    equipment.clear_rental
  end
end