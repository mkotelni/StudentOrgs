class Membership < ApplicationRecord
  belongs_to :student
  belongs_to :club
  validates :role, presence: true
end
