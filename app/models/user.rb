class User < ApplicationRecord
  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy

  validates :username, presence: true,
                       length: { in: 3..20 },
                       uniqueness: { case_sensitive: false },
                       format: { with: /\A\w+\z/, message: "can only use letters, numbers and underscores" }
  validates :email, presence: true,
                    uniqueness: { case_sensitive: false },
                    format: { with: URI::MailTo::EMAIL_REGEXP }
end
