class ArticlePolicy < ApplicationPolicy
  def index?
    true
  end

  def show?
    current_user.admin? || record.author == current_user || record.published?
  end

  def edit?
    current_user.admin? || (record.author == current_user && record.denied?) || (current_user.moderator? && record.pending?)
  end

  def create?
    current_user.admin? || current_user.author?
  end

  def update?
    current_user.admin? || (record.author == current_user && record.denied?) || (current_user.moderator? && record.pending?)
  end

  def destroy?
    current_user.admin?
  end

  def permitted_attributes
    if current_user.moderator?
      [:status]
    elsif current_user.author?
      [:title, :text]
    else
      [:title, :text, :status]
    end
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      if current_user.admin?
        scope.all
      elsif current_user.moderator?
        scope.where(status: Article.statuses[:pending])
      else
        scope.where(status: Article.statuses[:published]).or(scope.where(author: current_user))
      end.order(updated_at: :desc)
    end
  end
end
