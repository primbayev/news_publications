class Article < ApplicationRecord
  enum :status, { pending: 0, denied: 1, published: 2 }, default: :pending

  belongs_to :user

  validates_presence_of :comment, if: lambda { |article| article.denied? }

  def human_status
    I18n.t("activerecord.attributes.article.status_values.#{status}")
  end
end
