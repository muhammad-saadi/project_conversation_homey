class StatusChange < ApplicationRecord
    belongs_to :project
    belongs_to :user
  
    validates :old_status, :new_status, presence: true
end