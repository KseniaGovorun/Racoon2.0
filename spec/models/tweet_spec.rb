# == Schema Information
#
# Table name: tweets
#
#  id         :bigint           not null, primary key
#  body       :text
#  user_id    :bigint           not null
#  origin_id  :bigint           not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#

require 'rails_helper'

RSpec.describe Tweet, type: :model do
  let(:user) { create(:user) }
  let!(:tweet1) { create(:tweet, user: user) }
  let!(:tweet2) { create(:tweet, user: user) }


  context "associations" do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to have_many(:origin) }
    it { is_expected.to have_many(:comments) }
    it { is_expected.to have_many(:likes) }
  end

end
