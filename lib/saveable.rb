require_relative 'serializable'

module Saveable
  include Serializable
  def save_game
    puts 'Enter a name for your save.'
    file_name = gets.chomp
    f = File.new("./savegame/#{file_name}.yaml", 'w')
    f.puts serialize
  end

  def load_game
    show_saves
    puts 'Pick a file name from the list above.'
    file_name = gets.chomp
    f = File.read("./savegame/#{file_name}.yaml")
    File.delete("./savegame/#{file_name}.yaml")
    puts "file contents: #{f}"
    unserialize(f)
  end

  def show_saves
    saves = Dir['./savegame/*.yaml']
    saves.each do |save|
      puts save[11..-6]
    end
  end
end
