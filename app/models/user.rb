class User < ApplicationRecord
  has_many :posts
  has_many :recent_posts,
           -> { where('created_at > ?', Time.current-1.minute)},
           class_name: "Post"
end
