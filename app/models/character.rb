class Character < ApplicationRecord
  validates_presence_of :name
  validates_presence_of :description

  validates :strength, :coordination, :health, :beauty,
            :intellect, :reason, :creativity, :influence,
            numericality: { only_integer: true, greater_than: 0, less_than_or_equal_to: 20 },
            presence: true

  has_one_attached :image

  # Secondary attributes
  def willpower
    ((health + influence * 2) / 3.0).round
  end

  def max_spirit
    intellect + reason + creativity + health + willpower
  end

  def perception
    ((intellect + reason + creativity) / 3.0).round
  end

  def system_strength
    ((health * 2 + willpower) / 3.0).round
  end

  def fitness
    ((strength + health) / 2.0).round
  end
end
