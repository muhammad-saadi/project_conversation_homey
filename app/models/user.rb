class User < ApplicationRecord
  enum role: [:engineer, :manager]
  
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :projects, foreign_key: 'manager_id', dependent: :nullify
  has_many :project_assignments, dependent: :destroy
  has_many :assigned_projects, through: :project_assignments, source: :project
  has_many :tickets, foreign_key: 'assignee_id', dependent: :nullify
  has_many :comments, dependent: :destroy
  has_many :status_changes, dependent: :nullify

  def assigned_to_project?(project)
    project_assignments.exists?(project_id: project.id)
  end
end