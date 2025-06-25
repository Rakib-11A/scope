class Employee < ApplicationRecord
  belongs_to :manager
  belongs_to :company

  # way - 1
  # def active_manager
  #   manager if manager&.status == 'active'
  # end
  #
  # def senior_manager
  #   manager if manager&.experience_years >= 5
  # end
  #
  # def high_paid_manager
  #   manager if manager&.salary >= 50000
  # end


  # way - 2
  # belongs_to :active_manager,
  #            -> { where(status: 'active') },
  #            class_name: 'Manager',
  #            foreign_key: 'manager_id'
  #
  # belongs_to :senior_manager,
  #             -> { where('experience_years >= ?',5)},
  #             class_name: 'Manager',
  #             foreign_key: 'manager_id'
  # belongs_to :high_paid_manager,
  #            ->{ where( 'salary >= ?' ,5000)},
  #            class_name: 'Manager',
  #            foreign_key: 'manager_id'

  # way - 3
  scope :with_active_manager, -> {
    joins(:manager).where(managers: { status: 'active' })
  }

  scope :with_high_paid_manager, -> {
    joins(:manager).where('managers.salary > ?', 50000)
  }

  scope :with_senior_manager, -> {
    joins(:manager).with('managers.experince_years >= ?', 5)
  }

  scope :with_active_senior_manager, ->{
    joins(:manager).where(managers: { status: 'active'})
                   .where('managers.experience_years >= ?', 5)
  }
end
