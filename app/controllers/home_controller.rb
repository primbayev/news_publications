class HomeController < ApplicationController
  def index
    @articles = Article.where(status: :published)
  end
end
