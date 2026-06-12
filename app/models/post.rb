class Post < ApplicationRecord
  belongs_to :user

  validates :title, presence: true, length: { in: 5..100 }
  validates :url, presence: true, format: { with: URI.regexp(%w[http https]) }
end
