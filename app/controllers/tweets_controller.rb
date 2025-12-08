class TweetsController < ApplicationController
  before_action :authenticate_user!

  def index
    @tweets = collection
  end

def show
    @tweet = resource
  end

  def new
    @tweet = Tweet.new
  end

  def create
    @tweet = current_user.tweets.build(tweet_params)

    if @tweet.save
      redirect_to tweets_path, notice: "Твіт успішно створено"
    else
      render :new, status: :unprocessable_entity, alert: "Не вдалося створити твіт"
    end
  end

  def edit
    @tweet = resource
  end

  def update
    @tweet = resource

    if @tweet.update(tweet_params)
      redirect_to tweets_path, notice: "Твіт успішно оновлено"
    else
      render :edit, status: :unprocessable_entity, alert: "Не вдалося оновити твіт"
    end
  end

  def destroy
    @tweet = resource

    if @tweet.destroy
      # Use 303 status code to force a GET request after the redirect
      redirect_to tweets_path, status: :see_other, notice: "Твіт успішно видалено"
    else
      redirect_to tweets_path, status: :see_other, alert: "Не вдалося видалити твіт"
    end
  end

  def error
    render "error"
  end

  def retweet
    @tweet = resource
    @retweet = current_user.tweets.build(origin_id: @tweet.id)

    respond_to do |format|
    if @retweet.save
        # For standard request (non-JS), use redirect with flash
        format.html { redirect_to tweets_path, notice: "Твіт успішно ретвітнуто" }
        # For JS request, render JS that will show flash message
        format.js { render js: "showFlashMessage('Твіт успішно ретвітнуто', 'success');" }
    else
        error_message = "Не вдалося ретвітнути твіт: #{@retweet.errors.full_messages.join(', ')}"
        format.html { redirect_to tweets_path, alert: error_message }
        format.js { render js: "showFlashMessage('#{j error_message}', 'error');" }
      end
    end
  end

  private

  def collection
    tweets = Tweet.ordered_by_creation
    if params[:hashtag].present?
      tweets = tweets.where("body LIKE ?", "%##{params[:hashtag]}%")
    end
    tweets
  end

  def resource
    collection.find(params[:id])
  end

  def tweet_params
    params.require(:tweet).permit(:body, :image)
  end
end
