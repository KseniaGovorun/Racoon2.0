# == Schema Information
#
# Table name: tweets
#
#  id         :bigint           not null, primary key
#  body       :text
#  user_id    :bigint           not null
#  origin_id  :bigint
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Tweet < ApplicationRecord
  scope :ordered_by_creation, -> { order(created_at: :desc) }
  scope :retweets, ->(tweet_id) { where(origin_id: tweet_id) }

  belongs_to :user
  belongs_to :origin, class_name: "Tweet", optional: true

  has_many :origin, class_name: "Tweet", foreign_key: :origin_id, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :comments, dependent: :destroy

  has_one_attached :image

  validates :body, length: { maximum: 300 }
  validate :unique_retweet_per_user, if: :retweet?
  validate :acceptable_image

  def author?(user)
    self.user == user
  end

  def retweet?
    origin_id.present?
  end
  
  def liked_by?(user)
    likes.exists?(user_id: user.id)
  end
  
  def likes_count
    likes.count
  end

  private

  def acceptable_image
    return unless image.attached?

    unless image.blob.byte_size <= 5.megabyte
      errors.add(:image, "занадто велике (має бути менше 5MB)")
    end

    acceptable_types = ["image/jpeg", "image/png", "image/gif"]
    unless acceptable_types.include?(image.content_type)
      errors.add(:image, "має бути JPEG, PNG або GIF")
    end
  end

  def unique_retweet_per_user
    return unless Tweet.exists?(user_id: user_id, origin_id: origin_id)

      errors.add(:base, "Ви вже ретвітнули цей твіт")
  end
end
