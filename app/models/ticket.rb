class Ticket < ApplicationRecord
    belongs_to :project
    belongs_to :user, optional: true
  
    validates :title, :description, presence: true
    validates :status, presence: true, inclusion: { in: %w[New In_Progress Resolved Closed] }
  
    STATUS_OPTIONS = %w[New In_Progress Resolved Closed]
end