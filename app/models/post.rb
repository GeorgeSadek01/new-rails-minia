class Post < ApplicationRecord
  validates :title, presence: true
  validates :content, presence: true

  belongs_to :creator, class_name: "User", foreign_key: :user_id
  has_many :editors_posts, dependent: :destroy
  has_many :editors, through: :editors_posts, source: :editor
end
