class Character < ApplicationRecord
  validates_presence_of :name
  validates_presence_of :description

  validates :strength, :coordination, :health, :beauty,
            :intellect, :reason, :creativity, :influence,
            numericality: { only_integer: true, greater_than: 0, less_than_or_equal_to: 20 },
            presence: true
end
