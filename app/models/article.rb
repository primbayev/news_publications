class Article < ApplicationRecord
  enum :status, { pending: 0, denied: 1, published: 2 }, default: :pending

  belongs_to :author, class_name: 'User'
  belongs_to :moderator, class_name: 'User', optional: true
end
