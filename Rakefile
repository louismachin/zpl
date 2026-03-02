task :test do
    require_relative './lexer'
    data = File.readlines('./examples/shipping_label.zpl')
    puts ZPL::lex(data)
end