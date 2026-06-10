class Article < ApplicationRecord
  belongs_to :user
  has_one_attached :image
  
  before_save :archive_if_reported_frequently

  private

  def archive_if_reported_frequently
    if (reports_count || 0) >= 3
      self.public = false
    end
  end
end
