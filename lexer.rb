module ZPL
    Command = Struct.new(:name, :params)

    class << self
        def lex(strings)
            commands = strings
                .map(&:chomp).join.split(/(?=[\^~])/)
                .map { |str| Command.new(str[0, 3], str[3..-1].split(',')) }
        end
    end
end