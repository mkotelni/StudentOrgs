class Student < ApplicationRecord
  has_many :memberships
  has_many :clubs, through: :memberships
  validates :name, presence: true

end
