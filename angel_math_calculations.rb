# TODO: Implement the AngelMathCalculations class with methods for various math calculations.

class AngelMathCalculations
  def calculate_array_sum_odd_or_even(array = [])
    raise "Invalid argument, it must be an array" unless array.is_a?(Array)
    raise "Array can not be empty" if array.empty?

    unless array.all? { |el| el.is_a?(Numeric) }
      raise "All your elements in the array must be numeric"
    end

    sum = array.sum
    calculate_odd_or_even(sum)
  end

  private

  def calculate_odd_or_even(n = nil)
    sanitized_number = Float(n)
    return "Even" if sanitized_number % 2 == 0
    "Odd"
  rescue ArgumentError, TypeError
    raise "Invalid argument, it must be a number"
  end
end
