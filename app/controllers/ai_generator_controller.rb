class AiGeneratorController < ApplicationController
  protect_from_forgery with: :null_session
  skip_before_action :verify_authenticity_token, only: [:generate]

  def new
    render turbo_stream: turbo_stream.update(
      "modal",
      partial: "shared/ai_modal"
    )
  end

  def generate
    if params[:prompt].blank?
      render json: { error: "Prompt cannot be empty" }, status: :unprocessable_entity
      return
    end

    begin
      text = AiGeneratorService.generate_tweet(params[:prompt])
      render json: { text: text }
    rescue => e
      Rails.logger.error("AI Controller Error: #{e.message}")
      render json: { error: "An error occurred while generating text" }, status: :internal_server_error
    end
  end
end 