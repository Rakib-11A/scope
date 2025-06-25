class Player < ApplicationRecord
  belongs_to :game
  belongs_to :level

  # Way - 1
  # belongs_to :next_level,
  #            ->(player) { where('required_level > ?',player.game.current_level)},
  #            class_name: 'Level',
  #            foreign_key: 'level_id',
  #            optional: true
  #
  # belongs_to :appropriate_level,
  #            ->(player) {
  #              where(
  #                'required_level <= ? AND difficulty = ?',
  #                player.skill_points,
  #                player.preferred_difficulty
  #              )
  #            },
  #            class_name: 'Level',
  #            foreign_key: 'level_id'

  # Way - 2
  def next_level
    game.levels.where('required_level > ?', game.current_level).first
  end

  def appropriate_level
    game.levels.where(
      'required_level <= ? AND difficulty = ?',
      skill_points,
      preferred_difficulty
    ).first
  end
end
