class Ticket < ApplicationRecord
    belongs_to :project
    belongs_to :assignee, class_name: 'User', foreign_key: 'user_id', optional: true
  
    validates :title, :description, presence: true
    validates :status, presence: true, inclusion: { in: %w[New In_Progress Resolved Closed] }
  
    STATUS_OPTIONS = %w[New In_Progress Resolved Closed]
  
    def assign_to(user)
      update(assignee: user) if project.engineers.include?(user)
    end
  end