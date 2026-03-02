module ZPL
    Command = Struct.new(:name, :params)

    class << self
        def lex(strings)
            strings
                .map(&:chomp)
                .join
                .split(/(?=[\^~])/)
                .reject(&:empty?)
                .map { |token| parse_command(token) }
        end

        private

        BLOCK_COMMANDS = ['^FD']

        def parse_command(token)
            name = token[/^[\^~][A-Z]{1,2}/]
            body = token[name.length..]

            if BLOCK_COMMANDS.include?(name)
                params = [body] # do not split field data
            else
                params = body&.split(',') || []
            end

            Command.new(name, params)
        end
    end
  end