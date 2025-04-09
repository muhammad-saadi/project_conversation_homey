class Project < ApplicationRecord
    belongs_to :manager, class_name: 'User', foreign_key: 'user_id'
    has_many :project_assignments, dependent: :destroy
    has_many :engineers, through: :project_assignments, source: :user
    has_many :tickets, dependent: :destroy
    has_many :comments, dependent: :destroy
    has_many :status_changes, dependent: :destroy
  
    validates :title, presence: true
    validates :status, presence: true, inclusion: { in: %w[Draft In_Progress Completed] }
  
    STATUS_OPTIONS = %w[Draft In_Progress Completed]
  
    after_initialize :set_default_status, if: :new_record?
  
    def set_default_status
      self.status ||= 'Draft'
    end
  
    def update_status(new_status, user)
      return if status == new_status
  
      status_changes.create(
        old_status: status,
        new_status: new_status,
        user: user
      )
      update(status: new_status)
    end
  
    def assign_engineer(user)
      project_assignments.create(user: user) unless engineers.include?(user)
    end
  
    def unassign_engineer(user)
      project_assignments.find_by(user: user)&.destroy
    end
  end