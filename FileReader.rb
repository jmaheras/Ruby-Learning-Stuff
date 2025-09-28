require 'json'

class FileReader

    attr_reader :people

    def initialize()
    @people = []
    end

    def read_file(filename)

        File.foreach(filename) do |line|
            line = line.chomp
            data = JSON.parse(line)
            @people << data
            #puts "#{data}"
        end
    end

    
end