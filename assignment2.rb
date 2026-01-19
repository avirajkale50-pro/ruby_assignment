sentance = gets
words  = sentance.split(" ")  
count = Hash.new(0)

words.each do |word|
  count[word] += 1
end

puts count