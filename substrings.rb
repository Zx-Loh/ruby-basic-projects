def substrings(text, dictionary)
  words = text.downcase.split(" ")
  string_count = Hash.new(0)

  dictionary.each do |substring|
    words.each do |word|
        if word.include? substring 
            if string_count[substring] == 0
                string_count[substring] = 1
            else
                string_count[substring] += 1
            end
        end
    end
  end

  return string_count
end

dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

puts substrings("Howdy partner, sit down! How's it going?", dictionary)