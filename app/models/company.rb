class Company < ApplicationRecord
  has_many :users, dependent: :nullify
  has_many :departments, dependent: :destroy
  has_many :job_postings, dependent: :destroy
  has_many :onboarding_templates, dependent: :destroy
  has_many :shifts, dependent: :destroy

  validates :name, :slug, presence: true
  validates :slug, uniqueness: true

  before_validation :generate_slug, on: :create

  private

    def generate_slug
      self.slug ||= name.to_s.parameterize if name.present?
    end
end
