require 'yaml'
# mixin

module Serializable
  def serialize
    YAML.dump({
                word: { target: @word.target,
                        display: @word.display },
                mistakes: @mistakes,
                guesses: @guesses
              })
  end

  def unserialize(string)
    data = YAML.load string
    puts "data: #{data}"
    @mistakes = data[:mistakes]
    @guesses = data[:guesses]
    @word = Word.new(data[:word][:target])
    @word.display = data[:word][:display]
  end
end
