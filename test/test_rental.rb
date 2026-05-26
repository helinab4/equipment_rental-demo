require "minitest/autorun"

require_relative "../user"
require_relative "../equipment"
require_relative "../rental"

class RentalTest < Minitest::Test
  def setup
    @user = User.new(
      id: 1,
      name: "Sara",
      role: "student"
    )

    @equipment = Equipment.new(
      id: 1,
      name: "Camera",
      category: "Electronics"
    )
  end

  def test_renting_available_equipment
    rental = Rental.new(
      user: @user,
      equipment: @equipment
    )

    assert_equal "active", rental.status
    assert_equal false, @equipment.available?
  end
end
require "minitest/autorun"

require_relative "../user"
require_relative "../equipment"
require_relative "../rental"

class RentalTest < Minitest::Test
  def setup
    @user = User.new(
      id: 1,
      name: "Sara",
      role: "student"
    )

    @equipment = Equipment.new(
      id: 1,
      name: "Camera",
      category: "Electronics"
    )
  end

  # First test (keep this)
  def test_renting_available_equipment
    rental = Rental.new(
      user: @user,
      equipment: @equipment
    )

    assert_equal "active", rental.status
    assert_equal false, @equipment.available?
  end

  # Add this below
  def test_renting_unavailable_equipment_raises_error
    Rental.new(
      user: @user,
      equipment: @equipment
    )

    assert_raises(RentalError) do
      Rental.new(
        user: @user,
        equipment: @equipment
      )
    end
  end

  # Add this too
  def test_cancelling_changes_status
    rental = Rental.new(
      user: @user,
      equipment: @equipment
    )

    rental.cancel

    assert_equal "cancelled", rental.status
  end

  # Add this too
  def test_cancelling_makes_equipment_available
    rental = Rental.new(
      user: @user,
      equipment: @equipment
    )

    rental.cancel

    assert_equal true, @equipment.available?
  end
end