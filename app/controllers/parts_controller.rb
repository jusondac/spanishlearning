class PartsController < ApplicationController
  def show
    @part = Part.includes(:words).find(params[:id])
    @categories = Category.includes(:parts).all
    @words_json = @part.words.map { |w| { id: w.id, english: w.english, spanish: w.spanish } }.to_json
  end

  def check_answer
    @part = Part.includes(:words).find(params[:id])
    @categories = Category.includes(:parts).all
    word = @part.words.find(params[:word_id])
    user_answer = params[:answer].to_s.strip.downcase

    if user_answer == word.spanish.downcase
      render json: { correct: true }
    else
      render json: { correct: false, correct_answer: word.spanish }
    end
  end
end
