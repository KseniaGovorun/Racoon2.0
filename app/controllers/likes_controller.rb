class LikesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_tweet

  def create
    @like = @tweet.likes.new(user: current_user)

    respond_to do |format|
      if @like.save
        format.html { redirect_back fallback_location: tweets_path, notice: "Твіт вподобано" }
        format.js { render js: "showFlashMessage('Твіт вподобано', 'success');" }
      else
        format.html { redirect_back fallback_location: tweets_path, alert: "Не вдалося вподобати твіт" }
        format.js { render js: "showFlashMessage('Не вдалося вподобати твіт', 'error');" }
      end
    end
  end

  def destroy
    @like = @tweet.likes.find_by(user_id: current_user.id)
    
    respond_to do |format|
      if @like&.destroy
        format.html { redirect_back fallback_location: tweets_path, notice: "Вподобання видалено" }
        format.js { render js: "showFlashMessage('Вподобання видалено', 'success');" }
      else
        format.html { redirect_back fallback_location: tweets_path, alert: "Не вдалося видалити вподобання" }
        format.js { render js: "showFlashMessage('Не вдалося видалити вподобання', 'error');" }
      end
    end
  end

  private

  def set_tweet
    @tweet = Tweet.find(params[:tweet_id])
  end
end 