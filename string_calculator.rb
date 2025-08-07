class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?

    if numbers.start_with?('//')
      delimiter_section, numbers = numbers[2..-1].split("\n", 2)
      delimiters = delimiter_section.scan(/\[([^\]]+)\]/).flatten
      delimiters = [delimiter_section.strip] if delimiters.empty?
      delimiter_regex = Regexp.union(delimiters)
    else
      delimiter_regex = /,|\n/
    end

    num_array = numbers.split(delimiter_regex).map(&:to_i)

    negatives = num_array.select { |num| num < 0 }
    raise "Negative numbers not allowed: #{negatives.join(', ')}" unless negatives.empty?

    num_array.reject { |num| num > 1000 }.sum
  end
end