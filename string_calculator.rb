class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?

    delimiter = ','
    numbers = numbers.strip.split(',')

    if numbers.size == 1
      return numbers.first.to_i
    end

    numbers = numbers.map(&:to_i).sum
  end
end