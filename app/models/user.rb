class User < ApplicationRecord
  validates :name, presence: true
  validates :dob, presence: true
  validates :email, presence: true,
                    uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email address" }
  validates :phone_number, presence: true

  has_many :posts, dependent: :destroy
  has_many :editors_posts, foreign_key: :editor_id, dependent: :destroy
  has_many :edited_posts, through: :editors_posts, source: :post
end
