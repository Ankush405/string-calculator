class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?

    delimiter = ','
    numbers = numbers.strip.split(',')

    return numbers.first.to_i if numbers.size == 1
  end
end