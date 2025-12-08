require 'net/http'
require 'json'

class AiGeneratorService
  def self.generate_tweet(prompt)
    uri = URI('https://api.openai.com/v1/chat/completions')
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true
    
    request = Net::HTTP::Post.new(uri)
    request['Content-Type'] = 'application/json'
    request['Authorization'] = "Bearer #{ENV['OPENAI_API_KEY']}"
    
    request_body = {
      model: "gpt-3.5-turbo",
      messages: [
        { role: "system", content: "Ти - помічник для написання твітів українською мовою. 
        Генеруй ЛИШЕ 1-2 короткі речення (не більше) загальним обсягом до 280 символів. 
        Обов'язково додавай 2-3 релевантні хештеги 
        та емоджі для покращення емоційного забарвлення повідомлення. 
        Хештеги мають бути написані українською мовою." },
        { role: "user", content: prompt }
      ],
      temperature: 0.7,
      max_tokens: 100
    }
    
    request.body = request_body.to_json
    response = http.request(request)
    
    if response.is_a?(Net::HTTPSuccess)
      json_response = JSON.parse(response.body)
      json_response.dig("choices", 0, "message", "content")
    else
      "Вибачте, сталася помилка при генерації тексту. Спробуйте ще раз."
    end
  rescue => e
    "Вибачте, сталася помилка при генерації тексту. Спробуйте ще раз."
  end
end 






