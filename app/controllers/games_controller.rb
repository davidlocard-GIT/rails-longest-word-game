require "open-uri"
require "json"

class GamesController < ApplicationController
  def new
    @letters = ("A".."Z").to_a.sample(10)
  end
  def score
    @word = params[:word]
    @letters = params[:letters].split(" ")
    @word_valid = @word.upcase.split("").all? { |letter| @letters.include?(letter) }
    if @word_valid
      begin
        response = URI.open("https://api.dictionaryapi.dev/api/v2/entries/en/#{@word}")
        data = JSON.parse(response.read)
        @real_word = data.any?
      rescue OpenURI::HTTPError
        @real_word = false
      end
    else
      @real_word = false
    end
  end
end
