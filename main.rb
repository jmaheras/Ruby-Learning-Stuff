require_relative 'FileReader.rb'


read = FileReader.new
read.read_file('titanic-parquet.json')

count = 0
read.people.each do |person|
if person["Survived"] == "1"
    #puts person["Name"]
    count +=1
end
end

total=1
read.people.each do |person|
    total +=1
end
puts "number of people that died #{total-count}"
puts "total number of people that were on titanic #{total}"
puts "number of people that survived #{count}"