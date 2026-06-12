class Announcement < ApplicationRecord
  belongs_to :author, class_name: "User"

  validates :title, :body, presence: true

  scope :published, -> { where.not(published_at: nil).where("published_at <= ?", Time.current) }
  scope :pinned_first, -> { order(pinned: :desc, published_at: :desc) }

  def publish!
    update!(published_at: Time.current) if published_at.nil?
  end

  def published?
    published_at.present? && published_at <= Time.current
  end
end
