class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?

    delimiter = ','
    numbers = numbers.gsub("\n", delimiter)
    numbers = numbers.split(delimiter).map(&:to_i)

    numbers.map(&:to_i).sum
  end
end