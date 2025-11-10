class League < ApplicationRecord
  has_many :matches, dependent: :destroy

  validates :name, presence: true
  validates :country, presence: true
  validates :season, presence: true
end
