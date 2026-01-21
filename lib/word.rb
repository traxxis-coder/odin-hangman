class Word
  attr_reader :target
  attr_accessor :display
  def initialize(string)
    @target = string
    @display = @target.gsub(/[a-z]/, '_').split('')
  end

  def to_s
    @display.join(' ')
  end

  def modify_display(guess)
    @target.split('').each_with_index do |letter, index|
      if guess == letter
        @display[index] = guess
      end
    end
  end
end