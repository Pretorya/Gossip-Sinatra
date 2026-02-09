class Gossip
    attr_accessor :author, :content
    def initialize(author, content)
        @author = author
        @content = content
    end

    def save
        CSV.open("./db/gossips.csv", "ab") do |csv|
            csv << [author, content]
        end
    end

    def self.all
        all_gossips = []
        CSV.foreach("./db/gossips.csv") do |row|
            all_gossips << Gossip.new(row[0], row[1])
        end
        all_gossips
    end

    def self.find(id)
        all_gossips = self.all
        all_gossips[id]
    end

end    