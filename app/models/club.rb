class Club < ApplicationRecord
  include Count

  has_many :memberships
  has_many :students, through: :memberships
  validates :name, presence: true, uniqueness: true
  validates :description, presence: true, length: { minimum: 10 }
end
