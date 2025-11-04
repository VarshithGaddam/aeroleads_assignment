class Article < ApplicationRecord
  validates :title, presence: true
  validates :content, presence: true
  
  scope :recent, -> { order(created_at: :desc) }
  scope :by_author, ->(author) { where(author: author) }
end
