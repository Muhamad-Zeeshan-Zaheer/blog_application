class Article < ApplicationRecord
  after_create :new_article_created
  include Visible

  has_many :comments

  validates :title, presence: true
  validates :body, presence: true , length: { minimum: 10 }

  def new_article_created
    puts "A new article has been created: #{self.title}"
  end
end
