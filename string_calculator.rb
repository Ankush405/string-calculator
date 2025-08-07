class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?

    delimiter = ','
    if numbers.start_with?('//')
      delimiter, numbers = numbers[2..-1].split("\n", 2)
      delimiter = delimiter.strip
    end

    numbers = numbers.gsub("\n", delimiter)
    num_array = numbers.split(delimiter).map(&:to_i)

    negatives = num_array.select { |num| num < 0 }
    raise "Negative numbers not allowed: #{negatives.join(', ')}" unless negatives.empty?

    num_array.reject { |num| num > 1000 }.sum
  end
end