class Equipment
    attr_reader :id, :name, :category
  
    def initialize(id:, name:, category:)
      @id = id
      @name = name
      @category = category
      @current_rental = nil
    end
  
    def available?
      @current_rental.nil?
    end
  
    def assign_rental(rental)
      @current_rental = rental
    end
  
    def clear_rental
      @current_rental = nil
    end
  end