module ApplicationHelper
  def linkify_hashtags(text)
    text.gsub(/#[\p{L}\d]+/) do |hashtag|
      link_to hashtag, tweets_path(hashtag: hashtag.delete('#')), class: "text-blue-500 hover:text-blue-700"
    end.html_safe
  end
end
