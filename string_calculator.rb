class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?

    delimiter = ','
    if numbers.start_with?('//')
      delimiter, numbers = numbers[2..-1].split("\n", 2)
      delimiter = delimiter.strip
    else
      numbers = numbers.gsub("\n", delimiter)
    end
    
    numbers = numbers.split(delimiter).map(&:to_i)
    numbers.map(&:to_i).sum
  end
end